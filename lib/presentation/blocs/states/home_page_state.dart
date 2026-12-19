import 'package:carcentric/core/utils/error_model.dart';
import 'package:carcentric/domain/models/car_brands_response_model.dart';
import 'package:carcentric/domain/models/home_response_model.dart';
import 'package:equatable/equatable.dart';

enum HomeApiState {
  initial,

  gettingCarBrandsData,
  gettingCarBrandsDataFaild,
  gettingCarBrandsDataSuccess,

  gettingHomePageData,
  gettingHomePageDataFaild,
  gettingHomePageDataSuccess,

  gettingCarsMostLiked,
  gettingCarsMostLikedFaild,
  gettingCarsMostLikedSuccess,

  gettingCarsRecentlyAdded,
  gettingCarsRecentlyAddedFaild,
  gettingCarsRecentlyAddedSuccess,

  gettingCarsMostSold,
  gettingCarsMostSoldFaild,
  gettingCarsMostSoldSuccess,

  searchingCar,
  searchingCarFaild,
  searchingCarSuccess,
}

class HomePageState extends Equatable {
  final HomeApiState apiCallStatus;
  final ErrorModel? errorMessage;
  final CarBrandsResponseModel? carBrandsResponseModel;
  final HomeResponseModel? homePageData;
  final HomeResponseModel? recentlyAddedCars;

  final HomeResponseModel? carsMostSold;
  final HomeResponseModel? carsMostLiked;

  final HomeResponseModel? searchedCars;
  final List<String>? searchHistory;

  const HomePageState({
    this.apiCallStatus = HomeApiState.initial,
    this.errorMessage,
    this.carBrandsResponseModel,
    this.recentlyAddedCars,
    this.homePageData,
    this.carsMostSold,
    this.carsMostLiked,
    this.searchedCars,
    this.searchHistory,
  });

  const HomePageState.initial()
    : apiCallStatus = HomeApiState.initial,
      errorMessage = null,
      carBrandsResponseModel = null,
      homePageData = null,
      recentlyAddedCars = null,
      carsMostSold = null,
      carsMostLiked = null,
      searchedCars = null,
      searchHistory = null;

  HomePageState copyWith({
    HomeApiState? apiCallStatus,
    ErrorModel? errorMessage,
    CarBrandsResponseModel? carBrandsResponseModel,
    HomeResponseModel? homePageData,
    HomeResponseModel? recentlyAddedCars,
    HomeResponseModel? carsMostSold,
    HomeResponseModel? carsMostLiked,
    HomeResponseModel? searchedCars,
    List<String>? searchHistory,
  }) {
    return HomePageState(
      apiCallStatus: apiCallStatus ?? this.apiCallStatus,
      errorMessage: errorMessage ?? this.errorMessage,
      carBrandsResponseModel:
          carBrandsResponseModel ?? this.carBrandsResponseModel,
      homePageData: homePageData ?? this.homePageData,
      recentlyAddedCars: recentlyAddedCars ?? this.recentlyAddedCars,
      carsMostSold: carsMostSold ?? this.carsMostSold,
      carsMostLiked: carsMostLiked ?? this.carsMostLiked,
      searchedCars: searchedCars ?? this.searchedCars,
      searchHistory: searchHistory ?? this.searchHistory,
    );
  }

  @override
  List<Object?> get props => [
    apiCallStatus,
    errorMessage,
    carBrandsResponseModel,
    homePageData,
    recentlyAddedCars,
    carsMostSold,
    carsMostLiked,
    searchedCars,
    searchHistory,
  ];
}
