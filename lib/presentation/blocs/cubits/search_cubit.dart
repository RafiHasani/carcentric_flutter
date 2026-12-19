import 'package:carcentric/core/utils/error_model.dart';
import 'package:carcentric/domain/repositories/search_repo.dart';
import 'package:carcentric/presentation/blocs/states/search_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SearchCubit extends Cubit<SearchState> {
  final SearchRepo repo;
  final SharedPreferences prefs;

  SearchCubit({required this.repo, required this.prefs})
    : super(const SearchState.initial());

  Future<void> searchCar(String? search) async {
    emit(state.copyWith(apiCallStatus: SearchApiState.searchingCar));

    try {
      final response = await repo.getSearchCars(search ?? '');

      response.fold(
        (error) {
          emit(
            state.copyWith(
              errorMessage: error,
              apiCallStatus: SearchApiState.searchingCarFaild,
            ),
          );
        },
        (response) {
          emit(
            state.copyWith(
              searchResult: response.data?.data,
              meta: response.data?.meta,
              apiCallStatus: SearchApiState.searchingCarSuccess,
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
          apiCallStatus: SearchApiState.searchingCarFaild,
        ),
      );
    }
  }
}
