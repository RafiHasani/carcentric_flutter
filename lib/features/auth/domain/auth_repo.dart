import 'package:carcentric/core/network/dio_service.dart';
import 'package:carcentric/core/utils/error_model.dart';
import 'package:carcentric/features/auth/domain/models/auth_response_model.dart';
import 'package:dio/dio.dart';
import 'package:fpdart/fpdart.dart';

abstract class AuthRepo {
  late final DioService dio;
  Future<Either<ErrorModel, Response>> login(Map<String, dynamic> body);
  Future<Either<ErrorModel, AuthResponseModel>> loginWithUsernamePassword({
    required String username,
    required String password,
  });

  Future<Either<ErrorModel, AuthResponseModel>> verifyCode(
    Map<String, dynamic> body,
  );

  Future<Either<ErrorModel, UpdateResponseModel>> getAuthedUser();

  Future<Either<ErrorModel, UpdateResponseModel>> updateProfile(
    Map<String, dynamic> body,
  );

  Future<Either<ErrorModel, Response<dynamic>>> changePassword(
    Map<String, dynamic> body,
  );

  Future<Either<ErrorModel, AuthResponseModel>> register({
    required String name,
    required String lastname,
    required String username,
    required String password,
    required String passwordConfirmation,
  });

  Future<Either<ErrorModel, Response<dynamic>>> logout();
}
