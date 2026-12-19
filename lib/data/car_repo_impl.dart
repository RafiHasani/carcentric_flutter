import 'package:carcentric/core/constants/endpoints.dart';
import 'package:carcentric/core/models/car_model.dart';
import 'package:carcentric/core/models/file_upload_model.dart';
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
import 'package:material_ui/material_ui.dart';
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
    required List<FileUploadModel> carImageList,
  }) async {
    try {
      final files = carImageList
          .map(
            (item) => {
              "fileName": item.fileName,
              "contentType": lookupMimeType(item.file?.path ?? '') ?? 'image',
              "fileKey": item.fileKey,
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

  @override
  Future<Either<ErrorModel, List<String>>> uploadImages({
    required List<FileUploadModel> carImageList,
    required List<FileUrlModel> carImageListUrl,
    required void Function(String id, int sent, int total) onProgress,
  }) async {
    try {
      final futures = carImageList.map((image) async {
        final key = image.fileKey;
        final uploadOption = carImageListUrl.firstWhere(
          (item) => item.fileKey == image.fileKey,
        );

        final bytes = await image.file!.readAsBytes();
        final contentType =
            lookupMimeType(image.file?.path ?? '') ??
            'application/octet-stream';

        await dio.put(
          uploadOption.uploadUrl ?? '',
          data: bytes,
          options: Options(
            contentType: contentType,
            headers: {Headers.contentLengthHeader: bytes.length},
            extra: {'skipAuth': true},
          ),

          onSendProgress: (count, total) {
            onProgress(key, count, total);
          },
        );
        return key;
      }).toList();

      final uploadedKeys = await Future.wait<String>(futures);

      return Right(uploadedKeys);
    } on DioException catch (e) {
      debugPrint(e.error.toString());
      return Left(
        ErrorModel(
          error: e.message ?? 'Upload failed',
          statusCode: e.response?.statusCode ?? 500,
        ),
      );
    } catch (e) {
      debugPrint(e.toString());
      return Left(ErrorModel(error: e.toString(), statusCode: 0));
    }
  }
}
