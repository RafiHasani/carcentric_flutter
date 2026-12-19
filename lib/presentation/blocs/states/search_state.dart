import 'package:carcentric/core/models/car_model.dart';
import 'package:carcentric/core/utils/error_model.dart';
import 'package:carcentric/domain/models/pagination_model.dart';
import 'package:equatable/equatable.dart';

enum SearchApiState {
  initial,
  searchingCar,
  searchingCarSuccess,
  searchingCarFaild,
}

class SearchState extends Equatable {
  final List<CarModel>? searchResult;
  final Meta? meta;
  final SearchApiState? apiCallStatus;
  final ErrorModel? errorMessage;

  const SearchState({
    this.searchResult,
    this.meta,
    this.apiCallStatus,
    this.errorMessage,
  });

  const SearchState.initial()
    : apiCallStatus = SearchApiState.initial,
      searchResult = null,
      meta = null,
      errorMessage = null;

  SearchState copyWith({
    List<CarModel>? searchResult,
    Meta? meta,
    SearchApiState? apiCallStatus,
    ErrorModel? errorMessage,
  }) {
    return SearchState(
      searchResult: searchResult ?? this.searchResult,
      meta: meta ?? this.meta,
      apiCallStatus: apiCallStatus ?? this.apiCallStatus,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [searchResult, meta, apiCallStatus, errorMessage];
}
