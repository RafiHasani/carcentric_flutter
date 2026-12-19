import 'package:carcentric/presentation/blocs/states/app_tab_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AppTabCubit extends Cubit<AppTabState> {
  AppTabCubit() : super(const AppTabState.home());

  void select(AppTab tab) {
    if (state.tab == tab) return;
    emit(AppTabState(tab: tab));
  }
}
