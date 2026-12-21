import 'package:carcentric/core/constants/endpoints.dart';
import 'package:carcentric/core/models/car_brand_model.dart';
import 'package:carcentric/core/network_service/dio_service.dart';

import 'package:carcentric/core/utils/error_model.dart';
import 'package:carcentric/domain/models/car_brands_response_model.dart';
import 'package:carcentric/domain/models/home_response_model.dart';
import 'package:carcentric/domain/models/pagination_model.dart';
import 'package:carcentric/domain/repositories/home_repo.dart';
import 'package:dio/dio.dart';
import 'package:fpdart/fpdart.dart';

class HomeRepoImpl implements HomeRepo {
  final DioService dio;

  HomeRepoImpl({required this.dio});

  @override
  Future<Either<ErrorModel, HomeResponseModel>> getCarsBySlug(String slug) {
    // TODO: implement getCarsBySlug
    throw UnimplementedError();
  }

  @override
  Future<Either<ErrorModel, List<CarBrandModel>>> getCarsBrands({
    String? qeury,
  }) async {
    try {
      final response = await dio.get(Endpoints.getCarBrands);
      if (response.statusCode == 200) {
        final json = response.data;
        final brands = CarBrandsResponseModel.fromJson(json).data ?? [];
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
  Future<Either<ErrorModel, HomeResponseModel>> getRecentAddedCars({
    String? qeury,
    Meta? meta,
  }) async {
    try {
      final response = await dio.get(
        Endpoints.getRecentlyAddedCars,
        queryParameters: {"brand": qeury, "limit": meta?.itemsPerPage ?? 20},
      );

      if (response.statusCode == 200) {
        final json = response.data;
        final brands = HomeResponseModel.fromJson(json);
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
}
