import 'package:carcentric/core/models/car_brand_model.dart';
import 'package:carcentric/core/utils/error_model.dart';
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
  final List<CarBrandModel>? carBrandsList;
  final HomeResponseModel? homePageData;
  final HomeResponseModel? recentlyAddedCars;

  final HomeResponseModel? carsMostSold;
  final HomeResponseModel? carsMostLiked;

  final HomeResponseModel? searchedCars;
  final List<String>? searchHistory;

  const HomePageState({
    this.apiCallStatus = HomeApiState.initial,
    this.errorMessage,
    this.carBrandsList,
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
      carBrandsList = null,
      homePageData = null,
      recentlyAddedCars = null,
      carsMostSold = null,
      carsMostLiked = null,
      searchedCars = null,
      searchHistory = null;

  HomePageState copyWith({
    HomeApiState? apiCallStatus,
    ErrorModel? errorMessage,
    List<CarBrandModel>? carBrandsList,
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
      carBrandsList: carBrandsList ?? this.carBrandsList,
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
    carBrandsList,
    homePageData,
    recentlyAddedCars,
    carsMostSold,
    carsMostLiked,
    searchedCars,
    searchHistory,
  ];
}
