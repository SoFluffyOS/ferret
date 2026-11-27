import ActivityKit
import CryptoKit
import Flutter
import Foundation
import UIKit

/// Sends files to a paired computer with a background `URLSession`, so a
/// big file keeps going after Ferret left the screen.
///
/// Dart asks the computer over the encrypted Ferret session for an upload
/// ticket: the port of its LocalSend HTTPS server, the SHA-256 of that
/// server's certificate, a session and a token per file. Each file then goes
/// to `POST /api/localsend/v2/upload` there, trusting that certificate only.
/// A Live Activity shows the file, the count and the progress.
///
/// iOS runs the uploads in its own process and relaunches Ferret in the
/// background to hand over what happened, through
/// `handleEvents(completionHandler:)`. What each upload needs is kept in a
/// file in Application Support, left out of backups, since the app may
/// have been gone in between. A file's token goes once it's sent.
final class BackgroundUploader: NSObject {
  static let shared = BackgroundUploader()
  static let sessionIdentifier = "io.sofluffy.ferret.background-upload"

  private static let channelName = "io.sofluffy.ferret/background_upload"
  /// Where jobs were kept before they moved to a file.
  private static let legacyJobsKey = "ferret.backgroundUploads"
  private static let jobsFileName = "BackgroundUploads.json"
  /// Tries per file. A failed upload starts the file again with the same
  /// token, which the computer allows while its session waits (15 minutes
  /// without uploads).
  private static let maxAttempts = 3
  private static let activityInterval: TimeInterval = 1
  /// What the computer answers once a session is over or a token is wrong:
  /// trying again can't help.
  private static let finalStatuses: Set<Int> = [400, 401, 403, 404, 409, 422]
  /// What the computer answers once its session ended: a retry iOS held
  /// back while Ferret was in the background came too late.
  private static let expiredStatuses: Set<Int> = [401, 403, 404]
  /// The computer forgets a session after 15 minutes without uploads.
  private static let staleAfter: TimeInterval = 15 * 60
  /// How long Live Activity updates and cancel notices may hold back
  /// telling iOS the session's events are handled.
  private static let finishPatience: TimeInterval = 5
  /// How long after reconnecting a job may have no upload left in the
  /// session, while iOS still hands over what finished meanwhile.
  private static let orphanGrace: TimeInterval = 10

  private var channel: FlutterMethodChannel?
  private var jobs: [String: UploadJob] = [:]
  private var finishEvents: (() -> Void)?
  private var eventsDelivered = false
  private var pendingWork = 0
  private var lastActivityUpdate: [String: Date] = [:]

  private lazy var session: URLSession = {
    let configuration = URLSessionConfiguration.background(withIdentifier: Self.sessionIdentifier)
    configuration.sessionSendsLaunchEvents = true
    configuration.isDiscretionary = false
    // The computer is on this Wi-Fi: over cellular it can't be reached, so
    // the upload waits for Wi-Fi to come back instead of failing.
    configuration.allowsCellularAccess = false
    configuration.httpMaximumConnectionsPerHost = 1
    if let group = Bundle.main.object(forInfoDictionaryKey: "FerretShareGroup") as? String, !group.isEmpty {
      configuration.sharedContainerIdentifier = group
    }
    return URLSession(configuration: configuration, delegate: self, delegateQueue: .main)
  }()

  private override init() {
    super.init()
    jobs = Self.loadJobs()
    guard UserDefaults.standard.object(forKey: Self.legacyJobsKey) != nil else { return }

    saveJobs()
    UserDefaults.standard.removeObject(forKey: Self.legacyJobsKey)
  }

  static func owns(_ identifier: String) -> Bool {
    identifier == sessionIdentifier
  }

  func attach(messenger: FlutterBinaryMessenger) {
    let channel = FlutterMethodChannel(name: Self.channelName, binaryMessenger: messenger)
    channel.setMethodCallHandler { [weak self] call, result in
      guard let self else { return }
      switch call.method {
      case "upload":
        if let error = self.start(call.arguments) {
          result(FlutterError(code: error, message: nil, details: nil))
          return
        }
        result(nil)
      default:
        result(FlutterMethodNotImplemented)
      }
    }
    self.channel = channel
    reconnect()
  }

  /// Joins the uploads iOS still runs for this app, so their events reach
  /// this delegate, and lets go of jobs and Live Activities nothing runs
  /// for any more, such as after the app was force quit.
  func reconnect() {
    UploadStaging.sweep()
    _ = session
    endOrphanActivities()
    stopOrphanJobsSoon()
  }

  /// iOS relaunched Ferret for this session: its events follow, then
  /// `completionHandler` lets iOS put the app back to sleep.
  func handleEvents(completionHandler: @escaping () -> Void) {
    finishEvents = completionHandler
    eventsDelivered = false
    reconnect()
  }

  /// Asks Dart for an upload ticket to `device`, then sends the files at
  /// `paths`. `done` gets nil once the upload started, or why it couldn't.
  func send(device: String, paths: [String], done: @escaping (String?) -> Void) {
    guard let channel else {
      done("not_ready")
      return
    }

    channel.invokeMethod("ticket", arguments: ["device": device, "paths": paths]) { [weak self] answer in
      guard let self else { return }
      guard let answer = answer as? [String: Any], answer["ok"] as? Bool == true else {
        let error = (answer as? [String: Any])?["error"] as? String
        done(error ?? "failed")
        return
      }

      let error = self.start(answer["upload"])
      if error != nil, let upload = answer["upload"] as? [String: Any],
        let sessionId = upload["sessionId"] as? String
      {
        channel.invokeMethod("cancel", arguments: ["device": device, "sessionId": sessionId])
      }
      done(error)
    }
  }

  /// Starts the upload Dart described. Returns why it couldn't, or nil.
  private func start(_ arguments: Any?) -> String? {
    guard let job = UploadJob(arguments) else { return "invalid" }
    guard jobs[job.sessionId] == nil else { return nil }

    let missing = job.files.contains { !FileManager.default.isReadableFile(atPath: $0.path) }
    if missing {
      return "missing_file"
    }

    jobs[job.sessionId] = job
    saveJobs()
    for file in job.files {
      upload(file, of: job)
    }
    startActivity(for: job)
    return nil
  }

  private func upload(_ file: UploadJob.File, of job: UploadJob) {
    guard let url = job.uploadURL(for: file) else { return }

    var request = URLRequest(url: url)
    request.httpMethod = "POST"
    request.setValue("application/octet-stream", forHTTPHeaderField: "Content-Type")
    let task = session.uploadTask(with: request, fromFile: URL(fileURLWithPath: file.path))
    task.taskDescription = UploadJob.taskDescription(sessionId: job.sessionId, fileId: file.fileId)
    task.countOfBytesClientExpectsToSend = file.size
    task.countOfBytesClientExpectsToReceive = 0
    task.resume()
  }

  private func place(of task: URLSessionTask) -> (sessionId: String, index: Int)? {
    guard let description = task.taskDescription,
      let owner = UploadJob.parse(taskDescription: description),
      let job = jobs[owner.sessionId],
      let index = job.files.firstIndex(where: { $0.fileId == owner.fileId })
    else { return nil }

    return (owner.sessionId, index)
  }

  /// Ends `sessionId` once every file is sent, or as soon as one can't be.
  private func settle(_ sessionId: String) {
    guard let job = jobs[sessionId] else { return }

    if job.stopped || job.files.allSatisfy(\.done) {
      for file in job.files {
        UploadStaging.remove(file.path)
      }
    }

    if job.stopped {
      cancelTasks(of: sessionId)
      holdOn("Ferret cancel notice") { done in
        CancelNotice.send(for: job, done: done)
      }
      jobs[sessionId] = nil
      saveJobs()
      var phase = TransferPhase.stopped
      if job.expired == true {
        phase = .expired
      }
      endActivity(for: job, phase: phase)
      return
    }

    guard job.files.allSatisfy(\.done) else {
      saveJobs()
      updateActivity(for: job, force: true)
      return
    }

    jobs[sessionId] = nil
    saveJobs()
    endActivity(for: job, phase: .sent)
  }

  private func cancelTasks(of sessionId: String) {
    session.getAllTasks { tasks in
      for task in tasks {
        guard let description = task.taskDescription,
          let owner = UploadJob.parse(taskDescription: description),
          owner.sessionId == sessionId
        else { continue }
        task.cancel()
      }
    }
  }

  /// Stops jobs that have no upload left in the session, once iOS had time
  /// to hand over the ones that finished while Ferret was gone.
  private func stopOrphanJobsSoon() {
    guard !jobs.isEmpty else { return }

    DispatchQueue.main.asyncAfter(deadline: .now() + Self.orphanGrace) { [weak self] in
      guard let self, !self.jobs.isEmpty else { return }

      self.session.getAllTasks { tasks in
        let running = Set(
          tasks.compactMap { $0.taskDescription.flatMap(UploadJob.parse(taskDescription:))?.sessionId })
        DispatchQueue.main.async {
          self.stopJobs(except: running)
        }
      }
    }
  }

  private func stopJobs(except running: Set<String>) {
    let orphans = jobs.filter { !running.contains($0.key) && !$0.value.files.allSatisfy(\.done) }
    for sessionId in orphans.keys {
      jobs[sessionId]?.stopped = true
      settle(sessionId)
    }
  }

  private static var jobsFile: URL? {
    guard
      let support = FileManager.default.urls(for: .applicationSupportDirectory, in: .userDomainMask)
        .first
    else { return nil }

    return support.appendingPathComponent(jobsFileName)
  }

  private func saveJobs() {
    guard let file = Self.jobsFile, let data = try? JSONEncoder().encode(jobs) else { return }

    do {
      try FileManager.default.createDirectory(
        at: file.deletingLastPathComponent(), withIntermediateDirectories: true)
      try data.write(to: file, options: [.atomic, .completeFileProtectionUntilFirstUserAuthentication])
      var values = URLResourceValues()
      values.isExcludedFromBackup = true
      var excluded = file
      try excluded.setResourceValues(values)
    } catch {
      NSLog("Ferret background upload: couldn't keep the uploads")
    }
  }

  private static func loadJobs() -> [String: UploadJob] {
    let legacy = UserDefaults.standard.data(forKey: legacyJobsKey)
    guard let data = jobsFile.flatMap({ try? Data(contentsOf: $0) }) ?? legacy,
      let jobs = try? JSONDecoder().decode([String: UploadJob].self, from: data)
    else { return [:] }
    return jobs
  }

  /// LocalSend's fingerprint: the SHA-256 of the certificate's DER bytes,
  /// in lowercase hex.
  static func fingerprint(of trust: SecTrust) -> String? {
    guard let chain = SecTrustCopyCertificateChain(trust) as? [SecCertificate],
      let leaf = chain.first
    else { return nil }

    let der = SecCertificateCopyData(leaf) as Data
    return SHA256.hash(data: der).map { String(format: "%02x", $0) }.joined()
  }
}

extension BackgroundUploader: URLSessionTaskDelegate {
  // Without a session-level challenge method, background sessions ask the
  // task for the server's certificate, which tells which ticket to pin to.
  func urlSession(
    _ session: URLSession,
    task: URLSessionTask,
    didReceive challenge: URLAuthenticationChallenge,
    completionHandler: @escaping (URLSession.AuthChallengeDisposition, URLCredential?) -> Void
  ) {
    guard challenge.protectionSpace.authenticationMethod == NSURLAuthenticationMethodServerTrust else {
      completionHandler(.performDefaultHandling, nil)
      return
    }

    guard let trust = challenge.protectionSpace.serverTrust,
      let place = place(of: task),
      let job = jobs[place.sessionId],
      let presented = Self.fingerprint(of: trust),
      presented == job.fingerprint
    else {
      if let place = place(of: task) {
        jobs[place.sessionId]?.stopped = true
      }
      NSLog("Ferret background upload: the computer showed another certificate")
      completionHandler(.cancelAuthenticationChallenge, nil)
      return
    }

    completionHandler(.useCredential, URLCredential(trust: trust))
  }

  func urlSession(
    _ session: URLSession,
    task: URLSessionTask,
    didSendBodyData bytesSent: Int64,
    totalBytesSent: Int64,
    totalBytesExpectedToSend: Int64
  ) {
    guard let place = place(of: task) else { return }
    jobs[place.sessionId]?.files[place.index].sent = totalBytesSent
    if let job = jobs[place.sessionId] {
      updateActivity(for: job, force: false)
    }
  }

  func urlSession(_ session: URLSession, task: URLSessionTask, didCompleteWithError error: Error?) {
    guard let place = place(of: task), var job = jobs[place.sessionId] else { return }

    let status = (task.response as? HTTPURLResponse)?.statusCode ?? 0
    var file = job.files[place.index]
    if error == nil && status == 200 {
      file.done = true
      file.sent = file.size
      file.token = ""
      job.files[place.index] = file
      jobs[place.sessionId] = job
      settle(place.sessionId)
      return
    }

    file.sent = 0
    file.attempts += 1
    job.files[place.index] = file
    let hopeless = job.stopped || Self.finalStatuses.contains(status) || file.attempts >= Self.maxAttempts
    if hopeless {
      if file.retriedInBackground == true && Self.expiredStatuses.contains(status) {
        job.expired = true
      }
      job.stopped = true
      jobs[place.sessionId] = job
      settle(place.sessionId)
      return
    }

    // iOS may hold a retry back while Ferret is in the background, until
    // after the computer stopped waiting.
    file.retriedInBackground = UIApplication.shared.applicationState == .background
    job.files[place.index] = file
    jobs[place.sessionId] = job
    saveJobs()
    upload(file, of: job)
  }
}

extension BackgroundUploader: URLSessionDelegate {
  /// Waits for Live Activity updates and cancel notices before letting iOS
  /// put the app back to sleep, though not for long.
  func urlSessionDidFinishEvents(forBackgroundURLSession session: URLSession) {
    eventsDelivered = true
    DispatchQueue.main.asyncAfter(deadline: .now() + Self.finishPatience) { [weak self] in
      self?.callFinishEvents()
    }
    finishEventsIfIdle()
  }
}

extension BackgroundUploader {
  /// Runs `work` under a background task, so iOS gives it time to finish
  /// even after the session's events are handled. `work` calls its
  /// argument once done.
  private func holdOn(_ name: String, _ work: (@escaping () -> Void) -> Void) {
    pendingWork += 1
    var task: UIBackgroundTaskIdentifier = .invalid
    var ended = false
    let end = { [weak self] in
      guard !ended else { return }
      ended = true
      if task != .invalid {
        UIApplication.shared.endBackgroundTask(task)
        task = .invalid
      }
      self?.pendingWork -= 1
      self?.finishEventsIfIdle()
    }
    task = UIApplication.shared.beginBackgroundTask(withName: name) { end() }
    work {
      DispatchQueue.main.async { end() }
    }
  }

  private func finishEventsIfIdle() {
    guard eventsDelivered, pendingWork == 0 else { return }

    callFinishEvents()
  }

  private func callFinishEvents() {
    guard eventsDelivered else { return }

    eventsDelivered = false
    let finish = finishEvents
    finishEvents = nil
    finish?()
  }
}

extension BackgroundUploader {
  private func startActivity(for job: UploadJob) {
    guard #available(iOS 16.2, *) else { return }
    guard ActivityAuthorizationInfo().areActivitiesEnabled else { return }

    let attributes = TransferActivityAttributes(sessionId: job.sessionId, deviceName: job.deviceName)
    let content = ActivityContent(
      state: job.activityState(.sending), staleDate: Date().addingTimeInterval(Self.staleAfter))
    do {
      _ = try Activity.request(attributes: attributes, content: content)
    } catch {
      NSLog("Ferret background upload: no Live Activity")
    }
  }

  private func updateActivity(for job: UploadJob, force: Bool) {
    guard #available(iOS 16.2, *) else { return }

    let now = Date()
    if !force, let last = lastActivityUpdate[job.sessionId], now.timeIntervalSince(last) < Self.activityInterval {
      return
    }
    lastActivityUpdate[job.sessionId] = now

    guard let activity = Self.activity(for: job.sessionId) else { return }
    let content = ActivityContent(
      state: job.activityState(.sending), staleDate: now.addingTimeInterval(Self.staleAfter))
    holdOn("Ferret upload progress") { done in
      Task {
        await activity.update(content)
        done()
      }
    }
  }

  private func endActivity(for job: UploadJob, phase: TransferPhase) {
    lastActivityUpdate[job.sessionId] = nil
    guard #available(iOS 16.2, *) else { return }
    guard let activity = Self.activity(for: job.sessionId) else { return }

    let content = ActivityContent(state: job.activityState(phase), staleDate: nil)
    holdOn("Ferret upload ended") { done in
      Task {
        await activity.end(content, dismissalPolicy: .default)
        done()
      }
    }
  }

  /// Ends the Live Activities of uploads that are no longer kept, which
  /// ended while Ferret couldn't tell.
  private func endOrphanActivities() {
    guard #available(iOS 16.2, *) else { return }

    let orphans = Activity<TransferActivityAttributes>.activities.filter {
      jobs[$0.attributes.sessionId] == nil
    }
    for activity in orphans {
      holdOn("Ferret upload ended") { done in
        Task {
          await activity.end(nil, dismissalPolicy: .immediate)
          done()
        }
      }
    }
  }

  @available(iOS 16.2, *)
  private static func activity(for sessionId: String) -> Activity<TransferActivityAttributes>? {
    Activity<TransferActivityAttributes>.activities.first { $0.attributes.sessionId == sessionId }
  }
}

/// One upload ticket and how far each of its files got.
private struct UploadJob: Codable {
  struct File: Codable {
    let fileId: String
    /// Cleared once the file is sent.
    var token: String
    let path: String
    let name: String
    let size: Int64
    var sent: Int64
    var done: Bool
    var attempts: Int
    /// Whether the last try started while Ferret was in the background.
    var retriedInBackground: Bool?
  }

  let sessionId: String
  let deviceName: String
  let host: String
  let port: Int
  /// Lowercase hex SHA-256 of the computer's LocalSend certificate.
  let fingerprint: String
  var files: [File]
  var stopped: Bool
  /// Stopped because the computer no longer waited for a retry.
  var expired: Bool?

  /// Reads the map Dart's `BackgroundUpload.toMap` makes.
  init?(_ arguments: Any?) {
    guard let map = arguments as? [String: Any],
      let sessionId = map["sessionId"] as? String, !sessionId.isEmpty,
      let host = map["host"] as? String, !host.isEmpty,
      let port = map["port"] as? Int, port > 0,
      let fingerprint = map["fingerprint"] as? String, !fingerprint.isEmpty,
      let entries = map["files"] as? [[String: Any]], !entries.isEmpty
    else { return nil }

    let files = entries.compactMap { entry -> File? in
      guard let fileId = entry["fileId"] as? String,
        let token = entry["token"] as? String,
        let path = entry["path"] as? String,
        let name = entry["name"] as? String,
        let size = entry["size"] as? Int
      else { return nil }
      return File(
        fileId: fileId, token: token, path: path, name: name,
        size: Int64(size), sent: 0, done: false, attempts: 0, retriedInBackground: nil)
    }
    guard files.count == entries.count else { return nil }

    self.sessionId = sessionId
    self.deviceName = map["deviceName"] as? String ?? ""
    self.host = host
    self.port = port
    self.fingerprint = fingerprint.lowercased()
    self.files = files
    self.stopped = false
    self.expired = nil
  }

  /// LocalSend's `/cancel` for this session: the computer ends the
  /// transfer right away instead of after its idle timeout.
  var cancelURL: URL? {
    var components = URLComponents()
    components.scheme = "https"
    components.host = host
    components.port = port
    components.path = "/api/localsend/v2/cancel"
    components.queryItems = [URLQueryItem(name: "sessionId", value: sessionId)]
    return components.url
  }

  func uploadURL(for file: File) -> URL? {
    var components = URLComponents()
    components.scheme = "https"
    components.host = host
    components.port = port
    components.path = "/api/localsend/v2/upload"
    components.queryItems = [
      URLQueryItem(name: "sessionId", value: sessionId),
      URLQueryItem(name: "fileId", value: file.fileId),
      URLQueryItem(name: "token", value: file.token),
    ]
    return components.url
  }

  static func taskDescription(sessionId: String, fileId: String) -> String {
    "\(sessionId)/\(fileId)"
  }

  static func parse(taskDescription: String) -> (sessionId: String, fileId: String)? {
    let parts = taskDescription.split(separator: "/", maxSplits: 1).map(String.init)
    guard parts.count == 2 else { return nil }
    return (parts[0], parts[1])
  }

  @available(iOS 16.2, *)
  func activityState(_ phase: TransferPhase) -> TransferActivityAttributes.ContentState {
    let current = files.first { !$0.done } ?? files.last
    return TransferActivityAttributes.ContentState(
      phase: phase,
      fileName: current?.name ?? "",
      filesDone: files.filter(\.done).count,
      fileCount: files.count,
      bytesSent: files.reduce(0) { $0 + $1.sent },
      totalBytes: files.reduce(0) { $0 + $1.size }
    )
  }
}

/// Tells the computer an upload stopped, over a short-lived session pinned
/// to the same certificate. Best effort: when it doesn't arrive, the
/// computer ends the transfer once it stays idle.
private final class CancelNotice: NSObject, URLSessionDelegate {
  private static let timeout: TimeInterval = 10

  private let fingerprint: String

  private init(fingerprint: String) {
    self.fingerprint = fingerprint
  }

  /// Calls `done` once the computer answered or gave up.
  static func send(for job: UploadJob, done: @escaping () -> Void) {
    guard let url = job.cancelURL else {
      done()
      return
    }

    let configuration = URLSessionConfiguration.ephemeral
    configuration.timeoutIntervalForRequest = timeout
    configuration.allowsCellularAccess = false
    let session = URLSession(
      configuration: configuration, delegate: CancelNotice(fingerprint: job.fingerprint),
      delegateQueue: nil)
    var request = URLRequest(url: url)
    request.httpMethod = "POST"
    session.dataTask(with: request) { _, _, _ in
      session.finishTasksAndInvalidate()
      done()
    }.resume()
  }

  func urlSession(
    _ session: URLSession,
    didReceive challenge: URLAuthenticationChallenge,
    completionHandler: @escaping (URLSession.AuthChallengeDisposition, URLCredential?) -> Void
  ) {
    guard challenge.protectionSpace.authenticationMethod == NSURLAuthenticationMethodServerTrust,
      let trust = challenge.protectionSpace.serverTrust,
      BackgroundUploader.fingerprint(of: trust) == fingerprint
    else {
      completionHandler(.cancelAuthenticationChallenge, nil)
      return
    }

    completionHandler(.useCredential, URLCredential(trust: trust))
  }
}
