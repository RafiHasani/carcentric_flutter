import 'package:carcentric/core/network_service/dio_service.dart';
import 'package:carcentric/core/utils/error_model.dart';
import 'package:carcentric/domain/models/home_response_model.dart';
import 'package:fpdart/fpdart.dart';

abstract class SearchRepo {
  late final DioService dio;

  Future<Either<ErrorModel, HomeResponseModel>> getSearchCars(String search);
  Future<Either<ErrorModel, HomeResponseModel>> getCarsBySlug(String slug);
}
