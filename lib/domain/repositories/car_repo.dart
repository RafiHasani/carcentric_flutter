import 'package:carcentric/core/models/car_model.dart';
import 'package:carcentric/core/models/file_upload_model.dart';
import 'package:carcentric/core/utils/error_model.dart';
import 'package:carcentric/domain/models/car_dto.dart';
import 'package:carcentric/domain/models/get_file_upload_url_response_model.dart';
import 'package:fpdart/fpdart.dart';

abstract class CarRepo {
  Future<Either<ErrorModel, CarModel>> addCar({required CreateCarDto car});

  Future<Either<ErrorModel, List<FileUrlModel>>> getUploadUrl({
    required List<FileUploadModel> carImageList,
  });

  Future<Either<ErrorModel, List<String>>> uploadImages({
    required List<FileUploadModel> carImageList,
    required List<FileUrlModel> carImageListUrl,
    required void Function(String id, int sent, int total) onProgress,
  });

  Future<Either<ErrorModel, String>> deleteImage({required String filekey});
}
