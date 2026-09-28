import 'package:carcentric/core/constants/endpoints.dart';
import 'package:carcentric/core/models/file_upload_model.dart';
import 'package:carcentric/core/network/dio_provider.dart';
import 'package:carcentric/core/network/dio_service.dart';
import 'package:carcentric/core/utils/error_model.dart';
import 'package:carcentric/domain/models/auth_response_model.dart';
import 'package:carcentric/domain/repositories/auth_repo.dart';
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fpdart/fpdart.dart';

final authRepoImplProvider = Provider((ref) {
  return AuthRepoImpl(dio: ref.read(dioServiceProvider));
});

class AuthRepoImpl implements AuthRepo {
  @override
  DioService dio;
  AuthRepoImpl({required this.dio});

  @override
  Future<Either<ErrorModel, AuthResponseModel>> login(
    Map<String, dynamic> body,
  ) async {
    try {
      final response = await dio.post(Endpoints.login, data: body);

      if (response.statusCode == 204 ||
          response.statusCode == 201 ||
          response.statusCode == 200) {
        final authResponseModel = AuthResponseModel.fromJson(response.data);
        return Right(authResponseModel);
      } else {
        return left(
          ErrorModel(
            error: response.statusMessage ?? 'Something went wrong',
            statusCode: response.statusCode ?? 400,
          ),
        );
      }
    } on DioException catch (e) {
      return Left(e.error as ErrorModel);
    }
  }

  // @override
  // Future<Either<ErrorModel, Response<dynamic>>> logout() async {
  //   try {
  //     final response = await dio.delete(Endpoints.logout);

  //     if (response.statusCode == 204 || response.statusCode == 200) {
  //       return Right(response);
  //     } else {
  //       return left(
  //         ErrorModel(
  //           error: response.statusMessage ?? 'Something went wrong',
  //           statusCode: response.statusCode ?? 400,
  //         ),
  //       );
  //     }
  //   } on DioException catch (e) {
  //     return left(e.error as ErrorModel);
  //   }
  // }

  @override
  Future<Either<ErrorModel, UpdateResponseModel>> updateProfile(
    Map<String, dynamic> body,
  ) async {
    try {
      // Base payload
      final Map<String, dynamic> payload = {
        'name': body['name']?.toString().trim(),
        'last_name': body['last_name']?.toString().trim(),
        'dob': body['dob']?.toString().trim(),
        'address': body['address']?.toString().trim(),
        'is_producer': body['is_producer'] ? '1' : '0',
        'email': body['email']?.toString().trim(),
        'phone': body['phone']?.toString().trim(),
      };

      if (body['is_producer'] ?? false) {
        payload['bio'] = body['bio']?.toString().trim();
      }

      if (body['avatar'] != null && body['avatar'] is String) {
        payload['avatar'] = await MultipartFile.fromFile(
          body['avatar'],
          filename: body['avatar'].split('/').last,
        );
      }

      final formData = FormData.fromMap(payload);

      final response = await dio.post(
        Endpoints.updateProfile,
        data: formData,
        options: Options(contentType: 'multipart/form-data'),
      );

      if (response.statusCode == 200) {
        final updateResponseModel = UpdateResponseModel.fromJson(response.data);

        return Right(updateResponseModel);
      } else {
        return left(
          ErrorModel(
            error: response.statusMessage ?? 'Something went wrong',
            statusCode: response.statusCode ?? 400,
          ),
        );
      }
    } on DioException catch (e) {
      return left(e.error as ErrorModel);
    }
  }

  @override
  Future<Either<ErrorModel, AuthResponseModel>> register({
    required String name,
    required String username,
    required String password,
    required String role,
  }) async {
    try {
      final body = {
        "name": name,
        "username": username,
        "password": password,
        "role": role.toUpperCase(),
      };
      final response = await dio.post(Endpoints.signup, data: body);

      if (response.statusCode == 201 || response.statusCode == 200) {
        final authResponseModel = AuthResponseModel.fromJson(response.data);
        return Right(authResponseModel);
      } else {
        return left(
          ErrorModel(
            error: response.statusMessage ?? 'Something went wrong',
            statusCode: response.statusCode ?? 400,
          ),
        );
      }
    } on DioException catch (e) {
      return left(e.error as ErrorModel);
    }
  }

  @override
  Future<Either<ErrorModel, Response<dynamic>>> changePassword(
    Map<String, dynamic> body,
  ) async {
    try {
      final response = await dio.post(Endpoints.changePassword, data: body);

      if (response.statusCode == 204 || response.statusCode == 200) {
        return Right(response);
      } else {
        return left(
          ErrorModel(
            error: response.statusMessage ?? 'Something went wrong',
            statusCode: response.statusCode ?? 400,
          ),
        );
      }
    } on DioException catch (e) {
      return left(e.error as ErrorModel);
    }
  }

  @override
  Future<Either<ErrorModel, UpdateResponseModel>> getAuthedUser() {
    // TODO: implement getAuthedUser
    throw UnimplementedError();
  }

  @override
  Future<Either<ErrorModel, Response<dynamic>>> logout() async {
    try {
      final response = await Future.delayed(Duration(seconds: 3));

      if (response) {
        return Right(response);
      } else {
        return Right(response);
        // return left(
        //   ErrorModel(
        //     error: response.statusMessage ?? 'Something went wrong',
        //     statusCode: response.statusCode ?? 400,
        //   ),
        // );
      }
    } on DioException catch (e) {
      return Left(e.error as ErrorModel);
    }
  }

  @override
  Future<Either<ErrorModel, AuthResponseModel>> updateProfilePhoto(
    FileUploadModel fileUpload,
  ) async {
    final Map<String, dynamic> formDataMap = {};

    formDataMap['file'] = await MultipartFile.fromFile(fileUpload.uploadUrl);

    // Wrap inside FormData
    final formData = FormData.fromMap(formDataMap);
    try {
      final response = await dio.post(
        Endpoints.uploadProfilePhoto,
        data: formData,
      );

      if (response.statusCode == 204 || response.statusCode == 201) {
        final responseModel = AuthResponseModel.fromJson(response.data);
        return Right(responseModel);
      } else {
        return left(
          ErrorModel(
            error: response.statusMessage ?? 'Something went wrong',
            statusCode: response.statusCode ?? 400,
          ),
        );
      }
    } on DioException catch (e) {
      return Left(e.error as ErrorModel);
    }
  }
}
