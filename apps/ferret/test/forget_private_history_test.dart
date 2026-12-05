import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;

/// Whether each feature module keeps something from the owner's other
/// devices that "Forget all devices and start over" must clear, through
/// `FeatureUi.forgetPrivateHistory`. A new module fails this test until it
/// is added here: decide, and implement it when it keeps anything.
const _forgets = {
  'actions': true,
  'calls': false, // Recent calls are read from the phone, never kept.
  'clipboard': true,
  'drop': true,
  'find': false, // Only a ring under way, gone with the connection.
  'handoff': true,
  'iphone': false, // Shows the iPhone's notices live; keeps only settings.
  'local_shelf': true,
  'media': false, // Only what plays right now, gone with the connection.
  'messages': true,
  'mirroring': true,
  'notifications': true,
  'phone_camera': true,
  'photos': true,
  'power': false,
  'remote_input': true,
  'scripting': false, // The owner's own scripts and settings.
  'updates': false,
  'wake': false,
};

void main() {
  final modules = Directory(p.join('..', '..', 'modules'));
  final featureUis = {
    for (final module in modules.listSync().whereType<Directory>())
      for (final file in _featureUiFiles(module)) p.basename(module.path): file,
  };

  test('every feature module is in the list', () {
    expect(featureUis.keys.toSet(), _forgets.keys.toSet());
  });

  for (final MapEntry(key: module, value: forgets) in _forgets.entries) {
    test(
      '$module ${switch (forgets) {
        true => 'clears',
        false => 'keeps nothing to clear',
      }} when starting over',
      () {
        final source = featureUis[module]?.readAsStringSync() ?? '';

        expect(source.contains('forgetPrivateHistory('), forgets);
      },
    );
  }
}

Iterable<File> _featureUiFiles(Directory module) {
  final ui = Directory(p.join(module.path, 'lib', 'ui'));
  if (!ui.existsSync()) {
    return const [];
  }

  return ui.listSync().whereType<File>().where(
    (file) => file.path.endsWith('_feature_ui.dart'),
  );
}
