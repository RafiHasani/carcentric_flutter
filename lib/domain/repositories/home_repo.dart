import 'package:carcentric/core/models/car_brand_model.dart';
import 'package:carcentric/core/utils/error_model.dart';
import 'package:carcentric/domain/models/home_response_model.dart';
import 'package:carcentric/domain/models/pagination_model.dart';
import 'package:fpdart/fpdart.dart';

abstract class HomeRepo {
  Future<Either<ErrorModel, List<CarBrandModel>>> getCarsBrands({
    String? qeury,
  });
  Future<Either<ErrorModel, HomeResponseModel>> getRecentAddedCars({
    String? qeury,
    Meta? meta,
  });
  Future<Either<ErrorModel, HomeResponseModel>> getCarsBySlug(String slug);
}
