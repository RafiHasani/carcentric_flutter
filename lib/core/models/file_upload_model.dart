import 'package:equatable/equatable.dart';
import 'package:image_picker/image_picker.dart';

class FileUploadModel extends Equatable {
  final String fileName;
  final String fileKey;
  final String uploadUrl;
  final XFile? file;

  const FileUploadModel({
    required this.fileName,
    required this.fileKey,
    required this.uploadUrl,
    this.file,
  });

  FileUploadModel copyWith({
    String? fileName,
    String? fileKey,
    String? uploadUrl,
    XFile? file,
  }) {
    return FileUploadModel(
      fileName: fileName ?? this.fileName,
      fileKey: fileKey ?? this.fileKey,
      uploadUrl: uploadUrl ?? this.uploadUrl,
      file: file ?? this.file,
    );
  }

  @override
  List<Object?> get props => [fileName, fileKey, uploadUrl, file];

  @override
  String toString() {
    return '''FileUploadModel(fileName: $fileName, fileKey: $fileKey, uploadUrl: $uploadUrl, file: $file)''';
  }
}
