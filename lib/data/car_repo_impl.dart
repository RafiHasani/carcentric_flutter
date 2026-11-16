import 'package:carcentric/core/constants/endpoints.dart';
import 'package:carcentric/core/models/car_model.dart';
import 'package:carcentric/core/models/get_file_upload_url_model.dart';
import 'package:carcentric/core/network/dio_provider.dart';
import 'package:carcentric/core/network/dio_service.dart';
import 'package:carcentric/core/utils/error_model.dart';
import 'package:carcentric/domain/models/car_brands_response_model.dart';
import 'package:carcentric/domain/models/get_file_upload_url_response_model.dart';
import 'package:carcentric/domain/repositories/car_repo.dart';
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fpdart/fpdart.dart';
import 'package:image_picker/image_picker.dart';
import 'package:mime/mime.dart';

final carRepoImplProvider = Provider((ref) {
  return CarRepoImpl(dio: ref.read(dioServiceProvider));
});

class CarRepoImpl implements CarRepo {
  @override
  DioService dio;
  CarRepoImpl({required this.dio});

  @override
  Future<Either<ErrorModel, CarBrandsResponseModel>> addCar({
    required CarModel car,
  }) async {
    try {
      final response = await dio.get(Endpoints.getCarBrands);
      if (response.statusCode == 200) {
        final json = response.data;

        final brands = CarBrandsResponseModel.fromJson(json);

        return Right(brands);
      } else {
        return Left(
          ErrorModel(
            error: response.statusMessage ?? '',
            statusCode: response.statusCode ?? 400,
          ),
        );
      }
    } on DioException catch (e) {
      return Left(e.error as ErrorModel);
    }
  }

  @override
  Future<Either<ErrorModel, GetFileUploadUrlResponseModel>> getUploadUrl({
    required List<XFile> carImageList,
  }) async {
    try {
      final files = carImageList
          .map(
            (item) => {
              "fileName": item.name,
              "contentType": lookupMimeType(item.path) ?? 'image',
            },
          )
          .toList();

      final body = {'files': files};

      final response = await dio.post(Endpoints.getUploadUrl, data: body);

      if (response.statusCode == 200 || response.statusCode == 201) {
        final json = response.data;

        final fileUploadUrls = GetFileUploadUrlResponseModel.fromJson(json);

        return Right(fileUploadUrls);
      } else {
        return Left(
          ErrorModel(
            error: response.statusMessage ?? '',
            statusCode: response.statusCode ?? 400,
          ),
        );
      }
    } on DioException catch (e) {
      return Left(e.error as ErrorModel);
    }
  }
}
