import 'package:carcentric/core/app_providers/shared_pref_provider.dart';
import 'package:carcentric/core/models/car_model.dart';
import 'package:carcentric/core/utils/error_model.dart';
import 'package:carcentric/data/search_repo_impl.dart';
import 'package:carcentric/domain/models/pagination_model.dart';
import 'package:carcentric/domain/repositories/search_repo.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

final searchPageProvider =
    NotifierProvider.autoDispose<SearchPageNotifier, SearchPageState>(
      SearchPageNotifier.new,
    );

class SearchPageNotifier extends Notifier<SearchPageState> {
  late SearchRepo repo;
  late SharedPreferences? prefs;

  @override
  SearchPageState build() {
    prefs = ref.watch(sharedPreferencesProvider);
    repo = ref.read(searchRepoImplProvider);
    return SearchPageState.initial();
  }

  Future<void> searchCar(String? search) async {
    state = state.copyWith(apiCallStatus: .searchingCar);
    final response = await repo.getSearchCars(search ?? '');

    try {
      return await response.fold(
        (error) {
          state = state.copyWith(
            errorMessage: error,
            apiCallStatus: .searchingCarFaild,
          );
        },
        (response) async {
          state = state.copyWith(
            searchResult: response.data?.data,
            meta: response.data?.meta,
            apiCallStatus: .searchingCarSuccess,
          );
        },
      );
    } catch (e) {
      state = state.copyWith(
        errorMessage: ErrorModel(
          error: 'Something went wrong',
          statusCode: 400,
        ),
        apiCallStatus: .searchingCarFaild,
      );
    }
  }
}

class SearchPageState extends Equatable {
  final List<CarModel>? searchResult;
  final Meta? meta;
  final SearchApiState? apiCallStatus;
  final ErrorModel? errorMessage;

  const SearchPageState({
    this.searchResult,
    this.meta,
    this.apiCallStatus,
    this.errorMessage,
  });

  const SearchPageState.initial()
    : apiCallStatus = .initial,
      searchResult = null,
      meta = null,
      errorMessage = null;

  SearchPageState copyWith({
    List<CarModel>? searchResult,
    Meta? meta,
    SearchApiState? apiCallStatus,
    ErrorModel? errorMessage,
  }) {
    return SearchPageState(
      searchResult: searchResult ?? this.searchResult,
      meta: meta ?? this.meta,
      apiCallStatus: apiCallStatus ?? this.apiCallStatus,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [searchResult, apiCallStatus, errorMessage];
}

enum SearchApiState {
  initial,
  searchingCar,
  searchingCarSuccess,
  searchingCarFaild,
}
