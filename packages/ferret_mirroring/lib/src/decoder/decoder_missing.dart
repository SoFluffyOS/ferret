import 'dart:io';

/// This computer has no H.264 decoder at all, so a stream that only comes
/// as H.264, such as an iPhone's over AirPlay, can't show. Installing one
/// fixes it: [package] on Linux, the Media Feature Pack on a Windows N
/// edition.
class DecoderMissing implements Exception {
  const DecoderMissing({this.package});

  /// What this computer's owner can install, the way their system names
  /// it.
  factory DecoderMissing.here() {
    if (!Platform.isLinux) {
      return const DecoderMissing();
    }

    return DecoderMissing(
      package: linuxPackage(
        _osRelease(),
        flatpak: Platform.environment.containsKey('FLATPAK_ID'),
      ),
    );
  }

  /// Linux: the package that brings an H.264 decoder GStreamer can use.
  /// Null on Windows, where the Media Feature Pack does.
  final String? package;

  /// GStreamer's H.264 decoder package for the distribution that
  /// [osRelease] (the text of `/etc/os-release`) describes. Inside a
  /// Flatpak it comes with the runtime's codecs extension instead.
  static String linuxPackage(String osRelease, {bool flatpak = false}) {
    if (flatpak) {
      return 'org.freedesktop.Platform.codecs-extra';
    }

    final fields = _fields(osRelease);
    final families = [
      ?fields['ID'],
      ...?fields['ID_LIKE']?.split(' '),
    ];
    for (final family in families) {
      if (_packages[family] case final package?) {
        return package;
      }
    }

    return 'gst-libav';
  }

  /// By `ID` or `ID_LIKE`. Fedora's own libav plugin is built without
  /// H.264, while Cisco's OpenH264 one is a click away there.
  static const _packages = {
    'debian': 'gstreamer1.0-libav',
    'ubuntu': 'gstreamer1.0-libav',
    'fedora': 'gstreamer1-plugin-openh264',
    'rhel': 'gstreamer1-plugin-openh264',
    'arch': 'gst-libav',
    'opensuse': 'gstreamer-plugins-libav',
    'suse': 'gstreamer-plugins-libav',
    'alpine': 'gst-libav',
    'void': 'gst-libav',
    'gentoo': 'media-plugins/gst-plugins-libav',
  };

  static Map<String, String> _fields(String osRelease) {
    final fields = <String, String>{};
    for (final line in osRelease.split('\n')) {
      final equals = line.indexOf('=');
      if (equals < 1) {
        continue;
      }

      final key = line.substring(0, equals).trim();
      final value = line.substring(equals + 1).trim().replaceAll('"', '');
      fields[key] = value.toLowerCase();
    }

    return fields;
  }

  static String _osRelease() {
    for (final path in ['/etc/os-release', '/usr/lib/os-release']) {
      try {
        return File(path).readAsStringSync();
      } on FileSystemException {
        continue;
      }
    }

    return '';
  }

  @override
  String toString() => switch (package) {
    final package? => 'No H.264 decoder here: install $package',
    null => 'No H.264 decoder here: install the Media Feature Pack',
  };
}
