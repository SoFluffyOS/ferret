import 'dart:convert';
import 'dart:math' as math;

import 'package:core/core.dart';
import 'package:ferret_mirroring/ferret_mirroring.dart';
import 'package:mirroring/models/desktop_scale.dart';
import 'package:mirroring/models/mirror_record.dart';
import 'package:mirroring/models/quality_preset.dart';

/// Screen mirroring's settings, stored under `mirroring.*`.
class MirroringSettings {
  const MirroringSettings(this._store);

  static const enabledKey = 'mirroring.enabled';
  static const historyKey = 'mirroring.history';
  static const lookForCableKey = 'mirroring.look_for_cable';
  static const qualityKey = 'mirroring.quality';
  static const toolbarPinnedKey = 'mirroring.toolbar_pinned';
  static const cableToldKey = 'mirroring.cable_told';
  static const soundKey = 'mirroring.sound';
  static const soundVolumeKey = 'mirroring.sound_volume';
  static const sendSoundKey = 'mirroring.send_sound';
  static const controlAlwaysKey = 'mirroring.control_always';
  static const cameraEnabledKey = 'mirroring.camera_enabled';
  static const cameraAlwaysKey = 'mirroring.camera_always';
  static const cameraBlockedKey = 'mirroring.camera_blocked';
  static const cameraLensKey = 'mirroring.camera_lens';
  static const desktopScaleKey = 'mirroring.desktop_scale';
  static const desktopFavouritesKey = 'mirroring.desktop_favourites';
  static const desktopRecentKey = 'mirroring.desktop_recent';
  static const desktopLookKey = 'mirroring.desktop_look';
  static const desktopLayoutsKey = 'mirroring.desktop_layouts';
  static const desktopOwnKey = 'mirroring.desktop_own';
  static const desktopWelcomedKey = 'mirroring.desktop_welcomed';
  static const desktopAskBeforeClosingKey =
      'mirroring.desktop_ask_before_closing';

  /// How many phones' window layouts Ferret Desktop keeps.
  static const desktopLayoutsKept = 10;

  /// How many apps Ferret Desktop's Recent keeps for each phone.
  static const desktopRecentLength = 8;

  /// The one switch the cable and the receivers used to share. Only read,
  /// so a computer that had it on keeps both.
  static const moreWaysKey = 'mirroring.more_ways';
  static const receiverKeyPrefix = 'mirroring.receiver.';
  static const blockedDevicesKey = 'mirroring.blocked_devices';

  /// How many past times of mirroring the history keeps.
  static const historyLength = 20;

  final SettingsStore _store;

  /// Paired computers may ask to see this screen. On by default: Android
  /// still asks its owner every single time.
  bool get enabled => _store.get<bool>(enabledKey) ?? true;

  /// Paired computers the owner turned away for good: they can't even
  /// ask to see this screen.
  List<String> get blockedDevices => [
    for (final id in _store.get<List<Object?>>(blockedDevicesKey) ?? const [])
      if (id case final String deviceId) deviceId,
  ];

  bool isBlocked(String deviceId) => blockedDevices.contains(deviceId);

  /// Past times of mirroring on this device, newest first.
  List<MirrorRecord> get history => [
    for (final json in _store.get<List<Object?>>(historyKey) ?? const [])
      ?MirrorRecord.fromJson(json),
  ];

  /// This computer looks for Android phones with debugging on, plugged
  /// in or on the network. Off until the cable steps are first opened.
  bool get lookForCable => _store.get<bool>(lookForCableKey) ?? _hadMoreWays;

  Future<void> setLookForCable(bool value) =>
      _store.set(lookForCableKey, value);

  /// Whether the receiver [receiverId] listens for devices that send their
  /// screen here. Off until its owner flips the switch; [byDefault] only
  /// counts on a computer that had the old shared switch on.
  bool receiverOn(String receiverId, {required bool byDefault}) =>
      _store.get<bool>('$receiverKeyPrefix$receiverId') ??
      (_hadMoreWays && byDefault);

  Future<void> setReceiverOn(String receiverId, bool value) =>
      _store.set('$receiverKeyPrefix$receiverId', value);

  QualityPreset get quality => .named(_store.get<String>(qualityKey));

  Future<void> setQuality(QualityPreset preset) =>
      _store.set(qualityKey, preset.name);

  /// The toolbar stays under the picture instead of hiding over it.
  bool get toolbarPinned => _store.get<bool>(toolbarPinnedKey) ?? false;

  Future<void> setToolbarPinned(bool value) =>
      _store.set(toolbarPinnedKey, value);

  /// A shown screen's sound plays on this computer. On by default: over
  /// the cable it just works, and over Ferret the phone's owner decides
  /// whether sound is sent at all.
  bool get sound => _store.get<bool>(soundKey) ?? true;

  Future<void> setSound(bool value) => _store.set(soundKey, value);

  /// How loud a shown screen's sound plays here, from 0 to 1.
  double get soundVolume =>
      (_store.get<num>(soundVolumeKey) ?? 1).clamp(0, 1).toDouble();

  Future<void> setSoundVolume(double value) =>
      _store.set(soundVolumeKey, value.clamp(0, 1).toDouble());

  /// This phone sends what it plays along with its screen. Off until its
  /// owner turns it on, which is when Android asks for the permission.
  bool get sendSound => _store.get<bool>(sendSoundKey) ?? false;

  Future<void> setSendSound(bool value) => _store.set(sendSoundKey, value);

  /// The computers this phone's owner answered Always: they control it
  /// without asking while it shows them its screen.
  List<String> get controlAlways => [
    for (final id in _store.get<List<Object?>>(controlAlwaysKey) ?? const [])
      if (id case final String deviceId) deviceId,
  ];

  Future<void> setControlAlways(String deviceId, bool always) =>
      _store.set(controlAlwaysKey, [
        for (final id in controlAlways)
          if (id != deviceId) id,
        if (always) deviceId,
      ]);

  Future<void> clearControlAlways() =>
      _store.set(controlAlwaysKey, const <Object?>[]);

  /// Paired computers may ask to use this phone's camera. On by default:
  /// the owner still answers every computer that wasn't told Always.
  bool get cameraEnabled => _store.get<bool>(cameraEnabledKey) ?? true;

  Future<void> setCameraEnabled(bool value) =>
      _store.set(cameraEnabledKey, value);

  /// Paired computers the owner turned away for good: they can't even
  /// ask for the camera.
  List<String> get cameraBlocked => [
    for (final id in _store.get<List<Object?>>(cameraBlockedKey) ?? const [])
      if (id case final String deviceId) deviceId,
  ];

  bool isCameraBlocked(String deviceId) => cameraBlocked.contains(deviceId);

  Future<void> setCameraBlocked(String deviceId, bool blocked) =>
      _store.set(cameraBlockedKey, [
        for (final id in cameraBlocked)
          if (id != deviceId) id,
        if (blocked) deviceId,
      ]);

  /// The computers this phone's owner answered Always: its camera turns
  /// on for them without asking.
  List<String> get cameraAlways => [
    for (final id in _store.get<List<Object?>>(cameraAlwaysKey) ?? const [])
      if (id case final String deviceId) deviceId,
  ];

  Future<void> setCameraAlways(String deviceId, bool always) =>
      _store.set(cameraAlwaysKey, [
        for (final id in cameraAlways)
          if (id != deviceId) id,
        if (always) deviceId,
      ]);

  Future<void> clearCameraAlways() =>
      _store.set(cameraAlwaysKey, const <Object?>[]);

  /// The camera this computer asked a phone for last, to start with it
  /// again.
  MirrorLens get cameraLens =>
      MirrorLens.values.asNameMap()[_store.get<String>(cameraLensKey)] ?? .back;

  Future<void> setCameraLens(MirrorLens lens) =>
      _store.set(cameraLensKey, lens.name);

  /// The phones whose owner was told once that a cable doesn't ask.
  List<String> get cableTold => [
    for (final id in _store.get<List<Object?>>(cableToldKey) ?? const [])
      if (id case final String targetId) targetId,
  ];

  Future<void> addCableTold(String targetId) => _store.set(cableToldKey, [
    for (final id in cableTold)
      if (id != targetId) id,
    targetId,
  ]);

  /// Whether Ferret Desktop has said once where the phone's apps are: the
  /// person closed that, or opened an app.
  bool get desktopWelcomed => _store.get<bool>(desktopWelcomedKey) ?? false;

  Future<void> setDesktopWelcomed() => _store.set(desktopWelcomedKey, true);

  Future<void> setEnabled(bool value) => _store.set(enabledKey, value);

  Future<void> setBlocked(String deviceId, bool blocked) =>
      _store.set(blockedDevicesKey, [
        for (final id in blockedDevices)
          if (id != deviceId) id,
        if (blocked) deviceId,
      ]);

  Future<void> addRecord(MirrorRecord record) => _store.set(historyKey, [
    record.toJson(),
    for (final past in history.take(historyLength - 1)) past.toJson(),
  ]);

  /// Forgets past times of mirroring, and the apps Ferret Desktop opened
  /// last and had open when it closed.
  Future<void> clearHistory() async {
    await _store.set(historyKey, const <Object?>[]);
    await _store.set(desktopRecentKey, const <Object?>[]);
    await _store.set(desktopLayoutsKey, null);
  }

  bool get _hadMoreWays => _store.get<bool>(moreWaysKey) ?? false;

  /// Fires with the key of each setting that changes.
  Stream<String> get changes =>
      _store.changes.where((key) => key.startsWith('mirroring.'));

  /// How big apps draw themselves in Ferret Desktop's windows.
  DesktopScale get desktopScale =>
      DesktopScale.values.asNameMap()[_store.get<String>(desktopScaleKey)] ??
      .normal;

  Future<void> setDesktopScale(DesktopScale scale) =>
      _store.set(desktopScaleKey, scale.name);

  /// Whether Ferret Desktop asks before closing an app's window, which
  /// closes the app on the phone too. On until the person turns it off.
  bool get desktopAskBeforeClosing =>
      _store.get<bool>(desktopAskBeforeClosingKey) ?? true;

  Future<void> setDesktopAskBeforeClosing(bool ask) =>
      _store.set(desktopAskBeforeClosingKey, ask);

  /// How Ferret Desktop looks and behaves, as `DesktopPreferences.encode`
  /// wrote it: the theme, the wallpaper, the dock, windows and shortcuts.
  /// One for every phone.
  String? get desktopLook => _store.get<String>(desktopLookKey);

  Future<void> setDesktopLook(String look) => _store.set(desktopLookKey, look);

  /// [desktopLook] each time it changes, such as from another phone's
  /// desktop open beside this one.
  Stream<String?> get desktopLookChanges => _store.changes
      .where((key) => key == desktopLookKey)
      .map((_) => desktopLook);

  /// Where the windows of the phone [deviceId]'s desktop were when it last
  /// closed, as Fluffy Desktop writes it; null for a phone without one.
  String? desktopLayout(String deviceId) =>
      _perPhone(desktopLayoutsKey)[deviceId];

  /// Keeps [layout] for [deviceId], and the layouts of the phones used
  /// most recently, up to [desktopLayoutsKept].
  Future<void> setDesktopLayout(String deviceId, String layout) =>
      _setPerPhone(desktopLayoutsKey, deviceId, layout);

  /// What the phone [deviceId]'s desktop keeps as its own, apart from the
  /// look every phone's desktop shares: the dock's apps and the icons on
  /// its wallpaper, as Fluffy Desktop writes them.
  String? desktopOwn(String deviceId) => _perPhone(desktopOwnKey)[deviceId];

  /// Keeps [own] for [deviceId], and for the phones used most recently, up
  /// to [desktopLayoutsKept].
  Future<void> setDesktopOwn(String deviceId, String own) =>
      _setPerPhone(desktopOwnKey, deviceId, own);

  Future<void> _setPerPhone(String key, String deviceId, String value) {
    final others = [
      for (final entry in _perPhone(key).entries)
        if (entry.key != deviceId) entry,
    ];
    final kept = others.skip(
      math.max(0, others.length - (desktopLayoutsKept - 1)),
    );
    return _store.set(
      key,
      jsonEncode({
        for (final entry in kept) entry.key: entry.value,
        deviceId: value,
      }),
    );
  }

  /// The apps of the phone [deviceId] its owner keeps at hand in Ferret
  /// Desktop, by package name.
  List<String> desktopFavourites(String deviceId) =>
      _packagesOf(desktopFavouritesKey, deviceId);

  Future<void> setDesktopFavourite(
    String deviceId,
    String packageName, {
    required bool favourite,
  }) {
    final others = [
      for (final entry in _entries(desktopFavouritesKey))
        if (entry != _entry(deviceId, packageName)) entry,
    ];
    return _store.set(desktopFavouritesKey, [
      ...others,
      if (favourite) _entry(deviceId, packageName),
    ]);
  }

  /// The apps of the phone [deviceId] last opened in Ferret Desktop,
  /// newest first.
  List<String> desktopRecent(String deviceId) =>
      _packagesOf(desktopRecentKey, deviceId);

  Future<void> addDesktopRecent(String deviceId, String packageName) {
    final entry = _entry(deviceId, packageName);
    final kept = [
      for (final packageName in desktopRecent(deviceId))
        if (_entry(deviceId, packageName) != entry)
          _entry(deviceId, packageName),
    ].take(desktopRecentLength - 1);
    final otherPhones = [
      for (final other in _entries(desktopRecentKey))
        if (!other.startsWith('$deviceId/')) other,
    ];
    return _store.set(desktopRecentKey, [entry, ...kept, ...otherPhones]);
  }

  Map<String, String> _perPhone(String key) {
    final text = _store.get<String>(key);
    if (text == null) {
      return const {};
    }

    try {
      return switch (jsonDecode(text)) {
        final Map<String, Object?> json => {
          for (final MapEntry(:key, :value) in json.entries)
            if (value case final String text) key: text,
        },
        _ => const {},
      };
    } on FormatException {
      return const {};
    }
  }

  List<String> _entries(String key) => [
    for (final entry in _store.get<List<Object?>>(key) ?? const [])
      if (entry case final String text) text,
  ];

  List<String> _packagesOf(String key, String deviceId) => [
    for (final entry in _entries(key))
      if (entry.startsWith('$deviceId/')) entry.substring(deviceId.length + 1),
  ];

  static String _entry(String deviceId, String packageName) =>
      '$deviceId/$packageName';
}
