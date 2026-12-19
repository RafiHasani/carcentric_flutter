import 'package:carcentric/core/models/file_upload_model.dart';
import 'package:carcentric/core/network_service/dio_service.dart';
import 'package:carcentric/core/utils/error_model.dart';
import 'package:carcentric/domain/models/auth_response_model.dart';
import 'package:dio/dio.dart';
import 'package:fpdart/fpdart.dart';

abstract class AuthRepo {
  late final DioService dio;
  Future<Either<ErrorModel, AuthResponseModel>> login(
    Map<String, dynamic> body,
  );

  Future<Either<ErrorModel, UpdateResponseModel>> getAuthedUser();

  Future<Either<ErrorModel, UpdateResponseModel>> updateProfile(
    Map<String, dynamic> body,
  );

  Future<Either<ErrorModel, AuthResponseModel>> updateProfilePhoto(
    FileUploadModel fileUpload,
  );

  Future<Either<ErrorModel, Response<dynamic>>> changePassword(
    Map<String, dynamic> body,
  );

  Future<Either<ErrorModel, AuthResponseModel>> register({
    required String name,
    required String username,
    required String password,
    required String role,
  });

  Future<Either<ErrorModel, Response<dynamic>>> logout();
}
