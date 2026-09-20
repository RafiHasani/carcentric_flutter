import 'package:carcentric/core/models/car_model.dart';
import 'package:carcentric/core/network/dio_service.dart';
import 'package:carcentric/core/utils/error_model.dart';
import 'package:carcentric/domain/models/car_brands_response_model.dart';
import 'package:fpdart/fpdart.dart';

abstract class CarRepo {
  late final DioService dio;

  Future<Either<ErrorModel, CarBrandsResponseModel>> addCar({
    required CarModel car,
  });
}
