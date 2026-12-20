import 'package:carcentric/core/configs/theme_data.dart';
import 'package:carcentric/core/constants/app_colors.dart';
import 'package:carcentric/presentation/blocs/states/app_lang_state.dart';
import 'package:carcentric/presentation/blocs/states/app_theme_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

class AppThemeCubit extends Cubit<AppThemeDataState> {
  final AppLang appLang;

  AppThemeCubit({required this.appLang})
    : super(
        AppThemeDataState(
          themeMode: ThemeMode.dark,
          themeData: _buildTheme(appLang: appLang, mode: ThemeMode.dark),
        ),
      );

  void toggleTheme() {
    final next = state.themeMode == ThemeMode.light
        ? ThemeMode.dark
        : ThemeMode.light;
    _setThemeMode(next);
  }

  void setThemeMode(ThemeMode mode) => _setThemeMode(mode);

  void updateLanguage(AppLang lang) {
    emit(
      AppThemeDataState(
        themeMode: state.themeMode,
        themeData: _buildTheme(appLang: lang, mode: state.themeMode),
      ),
    );
  }

  void _setThemeMode(ThemeMode mode) {
    emit(
      AppThemeDataState(
        themeMode: mode,
        themeData: _buildTheme(appLang: appLang, mode: mode),
      ),
    );
  }

  static ThemeData _buildTheme({
    required AppLang appLang,
    required ThemeMode mode,
  }) {
    final bool isLight =
        mode == ThemeMode.light ||
        (mode == ThemeMode.system &&
            WidgetsBinding.instance.platformDispatcher.platformBrightness ==
                Brightness.light);

    final String fontFamily = (appLang.name == AppLang.en.toString())
        ? 'Roboto'
        : 'BahijNazanin';

    return ThemeData(
      scaffoldBackgroundColor: isLight
          ? AppColors.scaffoldBackgroundColorLight
          : AppColors.scaffoldBackgroundColor,
      focusColor: AppColors.focueButtonColorLight,
      unselectedWidgetColor: AppColors.unFocuButtonColorLigth,
      primaryColorLight: AppColors.blackColor,
      primaryColor: AppColors.primaryColorLight,
      brightness: isLight ? Brightness.light : Brightness.dark,
      fontFamily: fontFamily,
      textTheme: isLight
          ? AppTheme.lightThemeData.textTheme
          : AppTheme.darkThemeData.textTheme,
    );
  }
}
