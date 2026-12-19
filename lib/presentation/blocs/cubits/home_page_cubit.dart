import 'package:carcentric/core/constants/contants.dart';
import 'package:carcentric/core/models/car_brand_model.dart';
import 'package:carcentric/core/utils/error_model.dart';
import 'package:carcentric/domain/repositories/home_repo.dart';
import 'package:carcentric/presentation/blocs/states/home_page_state.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

class HomePageCubit extends Cubit<HomePageState> {
  final HomeRepo repo;
  final SharedPreferences prefs;

  HomePageCubit({required this.repo, required this.prefs})
    : super(const HomePageState.initial()) {
    loadSearchHistory();
  }

  Future<void> getCarBrands() async {
    emit(state.copyWith(apiCallStatus: HomeApiState.gettingCarBrandsData));
    try {
      final response = await repo.getCarsBrands();

      response.fold(
        (error) {
          emit(
            state.copyWith(
              errorMessage: error,
              apiCallStatus: HomeApiState.gettingCarBrandsDataFaild,
            ),
          );
        },
        (data) {
          emit(
            state.copyWith(
              apiCallStatus: HomeApiState.gettingCarBrandsDataSuccess,
              carBrandsResponseModel: data,
            ),
          );
        },
      );
    } catch (e) {
      emit(
        state.copyWith(
          errorMessage: ErrorModel(
            error: 'Something went wrong',
            statusCode: 400,
          ),
          apiCallStatus: HomeApiState.gettingCarBrandsDataFaild,
        ),
      );
    }
  }

  Future<void> getRecentlyAddedCars({CarBrandModel? query}) async {
    emit(state.copyWith(apiCallStatus: HomeApiState.gettingCarsRecentlyAdded));
    try {
      final response = await repo.getRecentAddedCars(
        qeury: query?.name?.toLowerCase() ?? '',
      );

      response.fold(
        (error) {
          emit(
            state.copyWith(
              errorMessage: error,
              apiCallStatus: HomeApiState.gettingCarsRecentlyAddedFaild,
            ),
          );
        },
        (data) {
          emit(
            state.copyWith(
              apiCallStatus: HomeApiState.gettingCarsRecentlyAddedSuccess,
              recentlyAddedCars: data,
            ),
          );
        },
      );
    } catch (e) {
      emit(
        state.copyWith(
          errorMessage: ErrorModel(
            error: 'Something went wrong',
            statusCode: 400,
          ),
          apiCallStatus: HomeApiState.gettingCarsRecentlyAddedFaild,
        ),
      );
    }
  }

  Future<void> addSearchHistory(String? searchItem) async {
    try {
      if (searchItem != null && searchItem != '') {
        final List<String> searchHistoryList = state.searchHistory ?? [];
        if (!searchHistoryList.contains(searchItem)) {
          if (searchHistoryList.length < 10) {
            searchHistoryList.add(searchItem);
          } else {
            searchHistoryList.removeAt(0);
            searchHistoryList.add(searchItem);
          }
          await prefs.setStringList(Constants.searchHistory, searchHistoryList);
        }

        emit(state.copyWith(searchHistory: searchHistoryList));
      }
    } catch (e) {
      debugPrint('Storing history on local storage faild');
    }
  }

  void loadSearchHistory() {
    final List<String>? searchs = prefs.getStringList(Constants.searchHistory);
    emit(state.copyWith(searchHistory: searchs));
  }

  void deletehHistory() {
    prefs.remove(Constants.searchHistory);
    emit(state.copyWith(searchHistory: []));
  }
}
