import 'package:carcentric/core/network/dio_service.dart';
import 'package:carcentric/core/utils/error_model.dart';
import 'package:carcentric/features/auth/domain/models/auth_response_model.dart';
import 'package:fpdart/fpdart.dart';

abstract class UserModelRepo {
  late final DioService dio;
  Future<Either<ErrorModel, AuthResponseModel>> updateProfile(
    Map<String, dynamic> body,
  );
}
