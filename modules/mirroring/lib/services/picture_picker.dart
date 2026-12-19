import 'package:file_selector/file_selector.dart';
import 'package:flutter/foundation.dart';

/// Asks with the system's file picker for one picture, and gives its
/// bytes, or null when none was chosen. [label] names the pictures in the
/// picker's list of file types.
Future<Uint8List?> pickPicture({required String label}) async {
  final file = await openFile(
    acceptedTypeGroups: [
      XTypeGroup(
        label: label,
        extensions: const ['png', 'jpg', 'jpeg', 'gif', 'webp', 'bmp'],
        mimeTypes: const ['image/*'],
        uniformTypeIdentifiers: const ['public.image'],
      ),
    ],
  );
  if (file == null) {
    return null;
  }

  return file.readAsBytes();
}
