/// One file of a [BackgroundUpload]: where it is here and where it goes.
class BackgroundUploadFile {
  const BackgroundUploadFile({
    required this.path,
    required this.name,
    required this.size,
    required this.fileId,
    required this.token,
  });

  final String path;
  final String name;
  final int size;
  final String fileId;
  final String token;

  Map<String, Object> toMap() => {
    'path': path,
    'name': name,
    'size': size,
    'fileId': fileId,
    'token': token,
  };
}
