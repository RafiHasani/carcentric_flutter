class FileUploadModel {
  String fileName;
  String fileKey;
  String uploadUrl;

  FileUploadModel({
    required this.fileName,
    required this.fileKey,
    required this.uploadUrl,
  });

  FileUploadModel copyWith({
    String? fileName,
    String? fileKey,
    String? uploadUrl,
  }) {
    return FileUploadModel(
      fileName: fileName ?? this.fileName,
      fileKey: fileKey ?? this.fileKey,
      uploadUrl: uploadUrl ?? this.uploadUrl,
    );
  }
}
