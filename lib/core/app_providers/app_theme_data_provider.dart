import 'package:carcentric/core/app_providers/app_language_provider.dart';
import 'package:carcentric/core/app_providers/app_theme_provider.dart';
import 'package:carcentric/core/configs/theme_data.dart';
import 'package:carcentric/core/constants/app_colors.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final appThemeDataProvider = Provider<ThemeData>((ref) {
  final locale = ref.watch(appLangProvider);
  final brightness = ref.watch(appThemeProvider);

  final String fontFamily = (locale.languageCode == AppLang.en.toString())
      ? 'Roboto'
      : 'BahijNazanin';

  return ThemeData(
    scaffoldBackgroundColor: AppColors.scaffoldBackgroundColorLight,
    focusColor: AppColors.focueButtonColorLight,
    unselectedWidgetColor: AppColors.unFocuButtonColorLigth,
    primaryColorLight: AppColors.blackColor,
    primaryColor: AppColors.primaryColorLight,
    brightness: brightness == .light ? .dark : .light,
    fontFamily: fontFamily,
    textTheme: brightness == .light
        ? AppTheme.lightThemeData.textTheme
        : AppTheme.darkThemeData.textTheme,
  );
});
