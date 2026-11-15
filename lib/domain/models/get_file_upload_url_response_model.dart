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
  Options? options;

  FileUrlModel({this.options});

  FileUrlModel.fromJson(Map<String, dynamic> json) {
    options = json['options'] != null
        ? Options.fromJson(json['options'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (options != null) {
      data['options'] = options!.toJson();
    }
    return data;
  }
}

class Options {
  String? fileName;
  String? fileKey;
  String? uploadUrl;
  String? status;

  Options({this.fileName, this.fileKey, this.uploadUrl, this.status});

  Options.fromJson(Map<String, dynamic> json) {
    fileName = json['fileName'];
    fileKey = json['fileKey'];
    uploadUrl = json['uploadUrl'];
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['fileName'] = fileName;
    data['fileKey'] = fileKey;
    data['uploadUrl'] = uploadUrl;
    data['status'] = status;
    return data;
  }
}
