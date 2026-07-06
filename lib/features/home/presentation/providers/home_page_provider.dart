import 'package:carcentric/core/app_providers/shared_pref_provider.dart';
import 'package:carcentric/core/constants/contants.dart';
import 'package:carcentric/core/models/car_brand_model.dart';
import 'package:carcentric/core/utils/error_model.dart';
import 'package:carcentric/features/home/data/repository_impl/home_repo_impl.dart';
import 'package:carcentric/features/home/domain/models/car_brands_response_model.dart';
import 'package:carcentric/features/home/domain/models/home_response_model.dart';
import 'package:carcentric/features/home/domain/repositories/home_repo.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:shared_preferences/shared_preferences.dart';

final homePageProvider =
    StateNotifierProvider.autoDispose<HomePageNotifier, HomePageState>((ref) {
      final repo = ref.read(homeRepoImplProvider);
      final prefs = ref.watch(sharedPreferencesProvider);
      return HomePageNotifier(repo: repo, prefs: prefs);
    });

class HomePageNotifier extends StateNotifier<HomePageState> {
  final HomeRepo repo;
  final SharedPreferences prefs;

  HomePageNotifier({required this.repo, required this.prefs})
    : super(HomePageState.initial()) {
    loadSearchHistory();
  }

  Future<void> getCarBrands() async {
    state = state.copyWith(apiCallStatus: .gettingCarBrandsData);
    try {
      final response = await repo.getCarsBrands();

      return response.fold(
        (error) {
          state = state.copyWith(
            errorMessage: error,
            apiCallStatus: .gettingCarBrandsDataFaild,
          );
        },
        (data) {
          state = state.copyWith(
            apiCallStatus: .gettingCarBrandsDataSuccess,
            carBrandsResponseModel: data,
          );
        },
      );
    } catch (e) {
      state = state.copyWith(
        errorMessage: ErrorModel(
          error: 'Something went wrong',
          statusCode: 400,
        ),
        apiCallStatus: .gettingCarBrandsDataFaild,
      );
    }
  }

  Future<void> getRecentlyAddedCars({CarBrandModel? query}) async {
    state = state.copyWith(apiCallStatus: .gettingCarsRecentlyAdded);
    try {
      final response = await repo.getRecentAddedCars(qeury: query?.name ?? '');

      return response.fold(
        (error) {
          state = state.copyWith(
            errorMessage: error,
            apiCallStatus: .gettingCarsRecentlyAddedFaild,
          );
        },
        (data) {
          state = state.copyWith(
            apiCallStatus: .gettingCarsRecentlyAddedSuccess,
            recentlyAddedCars: data,
          );
        },
      );
    } catch (e) {
      state = state.copyWith(
        errorMessage: ErrorModel(
          error: 'Something went wrong',
          statusCode: 400,
        ),
        apiCallStatus: .gettingCarsRecentlyAddedFaild,
      );
    }
  }

  // Future<void> searchProducts({String? qeury}) async {
  //   try {
  //     state = state.copyWith(apiCallStatus: .searchingProduct);

  //     final response = await repo.searchProducts(
  //       qeury: {
  //         'filter': {'search': qeury},
  //       },
  //     );

  //     return response.fold(
  //       (error) {
  //         state = state.copyWith(
  //           errorMessage: error,
  //           apiCallStatus: .searchingProductFaild,
  //         );
  //       },
  //       (searchProducts) async {
  //         await addSearchHistory(qeury);

  //         state = state.copyWith(
  //           apiCallStatus: .searchingProductSuccess,
  //           searchedProduct: searchProducts,
  //         );
  //       },
  //     );
  //   } catch (e) {
  //     state = state.copyWith(
  //       errorMessage: ErrorModel(
  //         error: 'Something went wrong',
  //         statusCode: 400,
  //       ),
  //       apiCallStatus: .searchingProductFaild,
  //     );
  //   }
  // }

  Future<void> addSearchHistory(String? searchItem) async {
    try {
      if (searchItem != null && searchItem != '') {
        List<String> searchHistoryList = state.searchHistory ?? [];
        if (!searchHistoryList.contains(searchItem)) {
          if (searchHistoryList.length < 10) {
            searchHistoryList.add(searchItem);
            await prefs.setStringList(
              Constants.searchHistory,
              searchHistoryList,
            );
          } else {
            searchHistoryList.removeAt(0);
            searchHistoryList.add(searchItem);
            await prefs.setStringList(
              Constants.searchHistory,
              searchHistoryList,
            );
          }
        }

        state = state.copyWith(searchHistory: searchHistoryList);
      }
    } catch (e) {
      debugPrint('Storing history on local storage faild');
    }
  }

  void loadSearchHistory() {
    List<String>? searchs = prefs.getStringList(Constants.searchHistory);
    state = state.copyWith(searchHistory: searchs);
  }

  void deletehHistory() {
    prefs.remove(Constants.searchHistory);
    state = state.copyWith(searchHistory: []);
  }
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
    this.apiCallStatus = .initial,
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
    : apiCallStatus = .initial,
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

enum HomeApiState {
  initial,

  gettingCarBrandsData,
  gettingCarBrandsDataFaild,
  gettingCarBrandsDataSuccess,
  // gettingCategoryProductPage
  gettingHomePageData,
  gettingHomePageDataFaild,
  gettingHomePageDataSuccess,

  // gettingProductMostLiked
  gettingCarsMostLiked,
  gettingCarsMostLikedFaild,
  gettingCarsMostLikedSuccess,

  // gettingRecentlyAdded
  gettingCarsRecentlyAdded,
  gettingCarsRecentlyAddedFaild,
  gettingCarsRecentlyAddedSuccess,

  // gettingProductMostSold
  gettingCarsMostSold,
  gettingCarsMostSoldFaild,
  gettingCarsMostSoldSuccess,

  // searchingProduct
  searchingCar,
  searchingCarFaild,
  searchingCarSuccess,
}
