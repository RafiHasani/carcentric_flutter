import 'package:carcentric/core/models/car_model.dart';
import 'package:carcentric/core/network/dio_service.dart';
import 'package:carcentric/core/utils/error_model.dart';
import 'package:carcentric/domain/models/car_brands_response_model.dart';
import 'package:carcentric/domain/models/get_file_upload_url_response_model.dart';
import 'package:fpdart/fpdart.dart';
import 'package:image_picker/image_picker.dart';

abstract class CarRepo {
  late final DioService dio;

  Future<Either<ErrorModel, CarBrandsResponseModel>> addCar({
    required CarModel car,
  });

  Future<Either<ErrorModel, GetFileUploadUrlResponseModel>> getUploadUrl({
    required List<XFile> carImageList,
  });

  Future<Either<ErrorModel, List<String>>> uploadImages({
    required List<XFile> carImageList,
    required List<FileUrlModel> carImageListUrl,
    required void Function(String id, int sent, int total) onProgress,
  });
}
