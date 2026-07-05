import 'package:carcentric/core/network/dio_service.dart';
import 'package:carcentric/core/utils/error_model.dart';
import 'package:carcentric/features/home/domain/models/car_brands_response_model.dart';
import 'package:carcentric/features/home/domain/models/car_response_model.dart';
import 'package:fpdart/fpdart.dart';

abstract class HomeRepo {
  late final DioService dio;

  Future<Either<ErrorModel, CarBrandsResponseModel>> getCarsBrands({
    String? qeury,
  });
  Future<Either<ErrorModel, HomeResponseModel>> getRecentAddedCars({
    String? qeury,
  });
  Future<Either<ErrorModel, HomeResponseModel>> getCarsBySlug(String slug);
}
