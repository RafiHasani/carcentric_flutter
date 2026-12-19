import 'package:equatable/equatable.dart';

enum AppTab { home, search, map, profile }

class AppTabState extends Equatable {
  final AppTab tab;

  const AppTabState({required this.tab});

  const AppTabState.home() : tab = AppTab.home;

  @override
  List<Object?> get props => [tab];
}
