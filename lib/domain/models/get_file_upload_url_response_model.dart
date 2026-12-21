class GetFileUploadUrlResponseModel {
  List<FileUrlModel>? data;
  int? statusCode;
  String? message;
  String? error;

  GetFileUploadUrlResponseModel({
    this.data,
    this.statusCode,
    this.message,
    this.error,
  });

  GetFileUploadUrlResponseModel.fromJson(Map<String, dynamic> json) {
    if (json['data'] != null) {
      data = <FileUrlModel>[];
      json['data'].forEach((v) {
        data!.add(FileUrlModel.fromJson(v));
      });
    }
    statusCode = json['statusCode'];
    message = json['message'];
    error = json['error'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    data['statusCode'] = statusCode;
    data['message'] = message;
    data['error'] = error;
    return data;
  }
}

class FileUrlModel {
  String? fileName;
  String? fileKey;
  String? uploadUrl;
  String? downloadUrl;
  String? status;

  FileUrlModel({
    this.fileName,
    this.fileKey,
    this.uploadUrl,
    this.downloadUrl,
    this.status,
  });

  factory FileUrlModel.fromJson(Map<String, dynamic> json) {
    return FileUrlModel(
      fileName: json['fileName'],
      fileKey: json['fileKey'],
      uploadUrl: json['uploadUrl'],
      downloadUrl: json['downloadUrl'],
      status: json['status'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'fileName': fileName,
      'fileKey': fileKey,
      'uploadUrl': uploadUrl,
      'downloadUrl': downloadUrl,
      'status': status,
    };
  }
}
