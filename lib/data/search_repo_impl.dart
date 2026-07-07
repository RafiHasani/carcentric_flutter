import 'package:carcentric/core/constants/endpoints.dart';
import 'package:carcentric/core/network/dio_provider.dart';
import 'package:carcentric/core/network/dio_service.dart';
import 'package:carcentric/core/utils/error_model.dart';
import 'package:carcentric/domain/models/home_response_model.dart';
import 'package:carcentric/domain/repositories/search_repo.dart';
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fpdart/fpdart.dart';

final searchRepoImplProvider = Provider((ref) {
  return SearchRepoImpl(dio: ref.read(dioServiceProvider));
});

class SearchRepoImpl implements SearchRepo {
  @override
  DioService dio;
  SearchRepoImpl({required this.dio});

  @override
  Future<Either<ErrorModel, HomeResponseModel>> getCarsBySlug(String slug) {
    // TODO: implement getCarsBySlug
    throw UnimplementedError();
  }

  @override
  Future<Either<ErrorModel, HomeResponseModel>> getSearchCars(
    String search,
  ) async {
    try {
      final response = await dio.get(
        Endpoints.searchCar,
        queryParameters: {"title": search},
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
