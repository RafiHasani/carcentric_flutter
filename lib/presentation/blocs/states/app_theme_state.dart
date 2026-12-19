import 'package:equatable/equatable.dart';
import 'package:material_ui/material_ui.dart';

class AppThemeDataState extends Equatable {
  final ThemeMode themeMode;
  final ThemeData themeData;

  const AppThemeDataState({required this.themeMode, required this.themeData});

  @override
  List<Object?> get props => [themeMode, themeData];
}
