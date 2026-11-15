class GetFileUploadUrlModel {
  String fileName;
  String contentType;

  GetFileUploadUrlModel({required this.fileName, required this.contentType});

  GetFileUploadUrlModel copyWith({String? fileName, String? contentType}) {
    return GetFileUploadUrlModel(
      fileName: fileName ?? this.fileName,
      contentType: contentType ?? this.contentType,
    );
  }

  Map<String, dynamic> toJson() {
    return {'fileName': fileName, 'contentType': contentType};
  }
}
