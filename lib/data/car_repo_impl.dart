import 'package:carcentric/core/constants/endpoints.dart';
import 'package:carcentric/core/models/car_model.dart';
import 'package:carcentric/core/models/file_upload_model.dart';
import 'package:carcentric/core/network_service/dio_service.dart';
import 'package:carcentric/core/utils/error_model.dart';
import 'package:carcentric/domain/models/car_dto.dart';
import 'package:carcentric/domain/models/car_response_model.dart';
import 'package:carcentric/domain/models/get_file_upload_url_response_model.dart';
import 'package:carcentric/domain/repositories/car_repo.dart';
import 'package:dio/dio.dart';
import 'package:fpdart/fpdart.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mime/mime.dart';

class CarRepoImpl implements CarRepo {
  final DioService dio;

  CarRepoImpl({required this.dio});

  @override
  Future<Either<ErrorModel, CarModel>> addCar({
    required CreateCarDto car,
  }) async {
    try {
      final response = await dio.post(Endpoints.addCar, data: car.toJson());
      if (response.statusCode == 201) {
        final apiResponse = ApiResponseModel.fromJson(response.data);
        final car = CarModel.fromJson(apiResponse.data);
        return Right(car);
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
  Future<Either<ErrorModel, List<FileUrlModel>>> getUploadUrl({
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

        final uploadUrlList = fileUploadUrls.data ?? [];

        return Right(uploadUrlList);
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
        final file = image.file;
        final fileLength = await file?.length();
        final uploadOption = carImageListUrl.firstWhere(
          (item) => item.fileKey == image.fileKey,
        );

        final contentType =
            lookupMimeType(image.file?.path ?? '') ??
            'application/octet-stream';

        await dio.put(
          uploadOption.uploadUrl ?? '',
          data: file?.openRead(),
          options: Options(
            contentType: contentType,
            headers: {Headers.contentLengthHeader: fileLength},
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

  @override
  Future<Either<ErrorModel, String>> deleteImage({
    required String filekey,
  }) async {
    try {
      final response = await dio.delete('${Endpoints.deleteCarImage}/$filekey');
      if (response.statusCode == 200) {
        return Right('Success');
      } else {
        return Left(
          ErrorModel(error: 'failed', statusCode: response.statusCode ?? 400),
        );
      }
    } catch (e) {
      return Left(ErrorModel(error: 'failed', statusCode: 400));
    }
  }
}
