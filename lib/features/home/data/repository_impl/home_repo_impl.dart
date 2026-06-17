import 'package:carcentric/core/network/dio_provider.dart';
import 'package:carcentric/core/network/dio_service.dart';
import 'package:carcentric/core/utils/error_model.dart';
import 'package:carcentric/features/home/domain/models/car_response_model.dart';
import 'package:carcentric/features/home/domain/repositories/home_repo.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fpdart/fpdart.dart';

final homeRepoImplProvider = Provider((ref) {
  return HomeRepoImpl(dio: ref.read(dioServiceProvider));
});

class HomeRepoImpl implements HomeRepo {
  @override
  DioService dio;
  HomeRepoImpl({required this.dio});

  @override
  Future<Either<ErrorModel, HomeResponseModel>> getCarsBySlug(String slug) {
    // TODO: implement getCarsBySlug
    throw UnimplementedError();
  }

  @override
  Future<Either<ErrorModel, HomeResponseModel>> getRecentCars({String? qeury}) {
    // TODO: implement getRecentCars
    throw UnimplementedError();
  }
}
