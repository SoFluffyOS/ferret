import 'dart:typed_data';

/// A file to drag out that isn't on this computer yet, such as a photo
/// still on a phone.
class PromisedDrag {
  const PromisedDrag({required this.name, required this.fetch, this.image});

  /// Its name where it lands on Windows, such as "IMG_2041.jpg", and what
  /// its icon is picked by. On Linux an app gets the path from [fetch], so
  /// it lands under that file's name.
  final String name;

  /// A picture to drag, such as a thumbnail.
  final Uint8List? image;

  /// The path of a local copy, or null when there is none to be had.
  final Future<String?> Function() fetch;
}
