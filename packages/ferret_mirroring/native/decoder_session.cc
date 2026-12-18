#include "decoder_session.h"

#include <cstdio>
#include <algorithm>
#include <future>
#include <sstream>
#include <utility>

#ifdef _WIN32
#include <objbase.h>
#endif

namespace ferret_mirroring {

namespace {

int64_t Nanoseconds(DecoderSession::Clock::time_point time) {
  return std::chrono::duration_cast<std::chrono::nanoseconds>(
             time.time_since_epoch())
      .count();
}

ColorMatrix MatrixOf(int coefficients) {
  switch (coefficients) {
    case 1:
      return ColorMatrix::kBt709;
    case 5:
    case 6:
      return ColorMatrix::kBt601;
    default:
      return ColorMatrix::kUnknown;
  }
}

}  // namespace

std::vector<BackendFactory> OrderBackends(std::vector<BackendFactory> factories,
                                          const std::string& choice) {
  if (choice.empty() || choice == "auto") {
    return factories;
  }

  if (choice == "none") {
    return {};
  }

  std::vector<BackendFactory> ordered;
  std::stringstream ids(choice);
  std::string id;
  while (std::getline(ids, id, ',')) {
    for (const BackendFactory& factory : factories) {
      if (factory.id == id) {
        ordered.push_back(factory);
      }
    }
  }

  // Names this platform hasn't, such as a Linux decoder asked for on
  // Windows, don't take every decoder away.
  if (ordered.empty()) {
    std::fprintf(stderr,
                 "ferret_mirroring: no decoder here is called \"%s\"; "
                 "using them all\n",
                 choice.c_str());
    return factories;
  }

  return ordered;
}

DecoderSession::DecoderSession(std::vector<BackendFactory> factories,
                               PictureOutput* store, Callbacks callbacks)
    : factories_(std::move(factories)),
      store_(store),
      callbacks_(std::move(callbacks)) {
  thread_ = std::thread([this] { Run(); });
}

DecoderSession::~DecoderSession() {
  std::vector<std::shared_ptr<ConfigureDone>> unanswered;
  {
    std::lock_guard<std::mutex> lock(mutex_);
    stopping_ = true;
    stopping_flag_ = true;
  }
  wake_.notify_all();
  thread_.join();
  {
    std::lock_guard<std::mutex> lock(mutex_);
    unanswered.swap(waiting_configures_);
  }

  // A configure still waiting gets an answer, so nobody waits for good.
  for (const auto& done : unanswered) {
    (*done)(ConfigureResult::kRefused, "The decoder closed");
  }
}

size_t DecoderSession::BytesOf(const PendingConfigure& pending) {
  // Its parameter sets, and about what keeping it costs besides.
  return pending.sps.size() + pending.pps.size() + 256;
}

void DecoderSession::ConfigureAsync(const Bytes& sps, const Bytes& pps,
                                    ConfigureDone done) {
  auto waiting = std::make_shared<ConfigureDone>(std::move(done));
  std::shared_ptr<ConfigureDone> superseded;
  bool posted = false;
  bool closed = false;
  {
    std::lock_guard<std::mutex> lock(mutex_);
    closed = stopping_;
  }
  if (closed) {
    (*waiting)(ConfigureResult::kRefused, "The decoder closed");
    return;
  }

  {
    std::lock_guard<std::mutex> lock(mutex_);

    waiting_configures_.push_back(waiting);
    if (last_configure_) {
      // Nothing is queued after it: this one takes its place.
      PendingConfigure& pending = *last_configure_;
      superseded = pending.done;
      auto& list = waiting_configures_;
      for (auto at = list.begin(); at != list.end(); at++) {
        if (*at == superseded) {
          list.erase(at);
          break;
        }
      }
      queued_bytes_ -= BytesOf(pending);
      pending.sps = sps;
      pending.pps = pps;
      pending.done = waiting;
      queued_bytes_ += BytesOf(pending);
    }

    if (!superseded) {
      auto pending = std::make_shared<PendingConfigure>(
          PendingConfigure{sps, pps, waiting});
      // Counted with the frames, so configurations take from the same
      // budget: past it, frames go and configurations then follow each
      // other and are replaced.
      queued_bytes_ += BytesOf(*pending);
      last_configure_ = pending;
      tasks_.push_back([this, pending] { RunConfigure(pending); });
      posted = true;
    }
  }

  if (posted) {
    wake_.notify_one();
  }
  if (superseded) {
    (*superseded)(ConfigureResult::kSuperseded, "A newer configuration came");
  }
}

void DecoderSession::RunConfigure(
    const std::shared_ptr<PendingConfigure>& pending) {
  Bytes sps;
  Bytes pps;
  std::shared_ptr<ConfigureDone> waiting;
  {
    std::lock_guard<std::mutex> lock(mutex_);
    if (last_configure_ == pending) {
      last_configure_.reset();
    }
    queued_bytes_ -= BytesOf(*pending);
    sps = std::move(pending->sps);
    pps = std::move(pending->pps);
    waiting = pending->done;
    auto& list = waiting_configures_;
    for (auto at = list.begin(); at != list.end(); at++) {
      if (*at == waiting) {
        list.erase(at);
        break;
      }
    }
  }

  {
    if (sps != sps_ || pps != pps_) {
      broken_.clear();
    }
    sps_ = sps;
    pps_ = pps;
    const SpsColor color = ReadSpsColor(sps);
    sps_matrix_ = color.matrix;
    sps_range_ = color.has_range ? static_cast<int>(color.full_range) : -1;
    needs_keyframe_ = true;
    since_keyframe_.clear();
    since_keyframe_bytes_ = 0;
    since_keyframe_complete_ = false;
    backend_.reset();
    std::string why;
    const ConfigureResult opened = OpenFrom(0, &why);
    (*waiting)(opened, why);
  }
}

ConfigureResult DecoderSession::Configure(const Bytes& sps, const Bytes& pps,
                                          std::string* detail) {
  auto answer =
      std::make_shared<std::promise<std::pair<ConfigureResult, std::string>>>();
  auto result = answer->get_future();
  ConfigureAsync(sps, pps,
                 [answer](ConfigureResult opened, const std::string& why) {
                   answer->set_value({opened, why});
                 });

  auto [opened, why] = result.get();
  if (detail != nullptr) {
    *detail = why;
  }
  return opened;
}

void DecoderSession::Decode(const uint8_t* data, size_t size, int64_t pts_us,
                            bool keyframe) {
  bool fell_behind = false;
  bool dropped = false;
  {
    std::lock_guard<std::mutex> lock(mutex_);
    if (stopping_ || size == 0) {
      return;
    }

    const bool too_much = queued_bytes_ + size > kMaxQueuedBytes;
    if (too_much && !dropping_) {
      dropping_ = true;
      fell_behind = true;
    }

    // Once dropping, only a keyframe that fits starts again.
    dropped = dropping_ && (!keyframe || too_much);
    if (!dropped) {
      dropping_ = false;
      queued_frames_++;
      queued_bytes_ += size;
    }
  }

  // Frames from here to the next keyframe are let go: the other side is
  // asked for one sooner.
  if (fell_behind && callbacks_.on_error) {
    callbacks_.on_error(kErrorFellBehind);
  }

  if (dropped) {
    return;
  }

  auto frame = std::make_shared<Frame>(
      Frame{Bytes(data, data + size), pts_us, keyframe});
  Post([this, frame] {
    {
      std::lock_guard<std::mutex> lock(mutex_);
      queued_frames_--;
      queued_bytes_ -= frame->data.size();
    }
    DecodeNow(*frame);
  });
}

std::string DecoderSession::backend() {
  std::lock_guard<std::mutex> lock(mutex_);
  return backend_id_;
}

void DecoderSession::Post(std::function<void()> task) {
  {
    std::lock_guard<std::mutex> lock(mutex_);
    tasks_.push_back(std::move(task));
    // Something is queued after the last configuration now.
    last_configure_.reset();
  }
  wake_.notify_one();
}

void DecoderSession::Run() {
#ifdef _WIN32
  const HRESULT com = CoInitializeEx(nullptr, COINIT_MULTITHREADED);
#endif
  while (true) {
    // A backend holding frames is looked at now and then even when no
    // new frame comes, so one that went quiet is left in time.
    const bool holding = backend_ && backend_->Pending() > 0;
    std::function<void()> task;
    {
      std::unique_lock<std::mutex> lock(mutex_);
      const auto ready = [this] { return stopping_ || !tasks_.empty(); };
      if (holding) {
        wake_.wait_for(lock, kStallCheckEvery, ready);
      }
      if (!holding) {
        wake_.wait(lock, ready);
      }
      if (stopping_) {
        break;
      }

      if (!tasks_.empty()) {
        task = std::move(tasks_.front());
        tasks_.pop_front();
      }
    }

    if (task) {
      task();
      continue;
    }

    if (backend_ && Stalled(Clock::now())) {
      FailOver();
    }
  }

  // Backends stop their own threads when they go, so no picture arrives
  // after this.
  backend_.reset();
  {
    std::lock_guard<std::mutex> lock(mutex_);
    tasks_.clear();
  }
#ifdef _WIN32
  if (SUCCEEDED(com)) {
    CoUninitialize();
  }
#endif
}

ConfigureResult DecoderSession::OpenFrom(size_t first, std::string* detail) {
  bool any_available = false;
  std::string reasons;
  for (size_t index = first; index < factories_.size(); index++) {
    const BackendFactory& factory = factories_[index];
    // A backend that broke on this stream is still on this computer.
    if (broken_.count(index) > 0) {
      any_available = true;
      reasons += factory.id + ": broke; ";
      continue;
    }

    std::unique_ptr<DecoderBackend> backend = factory.create();
    if (!backend) {
      continue;
    }

    any_available = true;
    std::string error;
    if (!backend->Open(sps_, pps_, &error)) {
      reasons += factory.id + ": " + error + "; ";
      continue;
    }

    backend_ = std::move(backend);
    backend_index_ = index;
    keyframe_fed_at_.reset();
    busy_since_ = Clock::time_point();
    fed_after_keyframe_ = 0;
    decoded_ = 0;
    {
      std::lock_guard<std::mutex> lock(mutex_);
      backend_id_ = factory.id;
    }
    if (callbacks_.on_backend) {
      callbacks_.on_backend(factory.id);
    }
    return ConfigureResult::kReady;
  }

  {
    std::lock_guard<std::mutex> lock(mutex_);
    backend_id_.clear();
  }
  if (!any_available) {
    *detail = "No H.264 decoder on this computer";
    return ConfigureResult::kNoDecoder;
  }

  *detail = reasons;
  return ConfigureResult::kRefused;
}

void DecoderSession::DecodeNow(const Frame& frame) {
  if (!backend_ || frame.data.empty()) {
    return;
  }

  if (needs_keyframe_ && !frame.keyframe) {
    return;
  }

  Frame complete{WithParameterSets(sps_, pps_, frame.data.data(),
                                   frame.data.size(), frame.keyframe),
                 frame.pts_us, frame.keyframe};
  if (frame.keyframe) {
    since_keyframe_.clear();
    since_keyframe_bytes_ = 0;
    since_keyframe_complete_ = true;
  }

  if (since_keyframe_complete_ &&
      since_keyframe_bytes_ + complete.data.size() > kMaxReplayedBytes) {
    since_keyframe_.clear();
    since_keyframe_bytes_ = 0;
    since_keyframe_complete_ = false;
  }

  if (since_keyframe_complete_) {
    since_keyframe_bytes_ += complete.data.size();
    since_keyframe_.push_back(complete);
  }

  DecodeResult result = DecodeResult::kOk;
  const bool fed = Feed(complete, &result);
  if (stopping_flag_) {
    return;
  }

  if (!fed || (result == DecodeResult::kFailed && decoded_ == 0)) {
    FailOver();
    return;
  }

  if (result == DecodeResult::kFailed) {
    needs_keyframe_ = true;
    if (callbacks_.on_error) {
      callbacks_.on_error(kErrorDecodeFailed);
    }
    return;
  }

  needs_keyframe_ = false;
}

bool DecoderSession::Feed(const Frame& frame, DecodeResult* result) {
  if (frame.keyframe && !keyframe_fed_at_) {
    keyframe_fed_at_ = Clock::now();
  }
  if (!frame.keyframe && keyframe_fed_at_) {
    fed_after_keyframe_++;
  }

  if (backend_->Pending() == 0) {
    busy_since_ = Clock::now();
  }

  while (backend_->Pending() >= kMaxPending) {
    if (stopping_flag_ || Stalled(Clock::now())) {
      return false;
    }
    backend_->WaitForRoom(kMaxPending, std::chrono::milliseconds(50));
  }

  *result = backend_->Decode(frame.data, frame.pts_us, *this);
  return *result != DecodeResult::kBroken && !Stalled(Clock::now());
}

// A backend that shows nothing two seconds after its keyframe, with
// frames waiting for it, or that holds frames two seconds without
// decoding one, isn't going to.
bool DecoderSession::Stalled(Clock::time_point now) const {
  if (decoded_ == 0) {
    return keyframe_fed_at_ && now - *keyframe_fed_at_ > kStallTimeout &&
           (backend_->Pending() > 0 || fed_after_keyframe_ > 0);
  }

  // Time spent with nothing to do doesn't count: the interval starts with
  // the last picture or with the work handed over since, the later.
  const auto last = Clock::time_point(std::chrono::duration_cast<Clock::duration>(
      std::chrono::nanoseconds(last_decoded_ns_.load())));
  const auto since = (std::max)(last, busy_since_);
  return backend_->Pending() >= kMaxPending && now - since > kStallTimeout;
}

// The backend broke, or never showed anything: the next one in order gets
// the frames since the last keyframe, so the picture comes without waiting
// for the phone to send another.
void DecoderSession::FailOver() {
  broken_.insert(backend_index_);
  backend_.reset();
  std::vector<Frame> replay;
  if (since_keyframe_complete_) {
    replay = since_keyframe_;
  }

  while (!stopping_flag_) {
    std::string why;
    if (OpenFrom(backend_index_ + 1, &why) != ConfigureResult::kReady) {
      needs_keyframe_ = true;
      if (callbacks_.on_error) {
        callbacks_.on_error(kErrorNoBackendLeft);
      }
      return;
    }

    bool broke = false;
    bool lost = false;
    for (const Frame& frame : replay) {
      DecodeResult result = DecodeResult::kOk;
      if (!Feed(frame, &result) ||
          (result == DecodeResult::kFailed && decoded_ == 0)) {
        broke = true;
        break;
      }
      // Frames after one that didn't decode would build on nothing.
      if (result == DecodeResult::kFailed) {
        lost = true;
        break;
      }
    }

    if (stopping_flag_) {
      return;
    }

    if (!broke) {
      needs_keyframe_ = replay.empty() || lost;
      if (lost && callbacks_.on_error) {
        callbacks_.on_error(kErrorDecodeFailed);
      }
      return;
    }

    broken_.insert(backend_index_);
    backend_.reset();
  }
}

// Every picture is decoded, so the next one has what it builds on, but one
// with newer frames behind it is only shown now and then: converting and
// drawing pictures nobody sees would only fall further behind.
void DecoderSession::OnImage(const DecodedImage& image) {
  const int64_t now = Nanoseconds(Clock::now());
  decoded_++;
  last_decoded_ns_ = now;
  const bool behind = image.backlog > 0 || queued_frames_ > 0;
  const int64_t shown_ago = now - last_shown_ns_;
  if (behind && shown_ago < std::chrono::nanoseconds(kShowEvery).count()) {
    return;
  }

  DecodedImage described = image;
  if (described.matrix == ColorMatrix::kUnknown) {
    described.matrix = MatrixOf(sps_matrix_);
  }
  const int range = sps_range_;
  if (range >= 0 && image.layout != PixelLayout::kRgba) {
    described.full_range = described.full_range || range == 1;
  }

  if (!store_->Put(described)) {
    return;
  }

  last_shown_ns_ = now;
  if (callbacks_.on_picture) {
    callbacks_.on_picture(image.pts_us, image.width, image.height);
  }
}

}  // namespace ferret_mirroring
