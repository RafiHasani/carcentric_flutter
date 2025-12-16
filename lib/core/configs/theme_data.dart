import 'package:carcentric_flutter/core/constants/app_colors.dart';
import 'package:carcentric_flutter/core/constants/text_styles.dart';
import 'package:flutter/material.dart';

class AppTheme {
  static ThemeData get lightThemeData => ThemeData(
    scaffoldBackgroundColor: AppColors.scaffoldBackgroundColorLight,
    focusColor: AppColors.focueButtonColorLight,
    unselectedWidgetColor: AppColors.unFocuButtonColorLigth,
    primaryColorLight: AppColors.blackColor,
    primaryColor: AppColors.primaryColorLight,
    textTheme: TextTheme(
      displayLarge: TextStyles.textStyleDisplayLarge,
      displayMedium: TextStyles.textStyleDisplayMedium,
      displaySmall: TextStyles.textStyleDisplaySmall,
      titleLarge: TextStyles.textStyleTitleLarge,
      titleMedium: TextStyles.textStyleTitleMedium,
      titleSmall: TextStyles.textStyleTitleSmall,
      bodyLarge: TextStyles.textStyleBodyLarge,
      bodyMedium: TextStyles.textStyleBodyMedium,
      bodySmall: TextStyles.textStyleBodySmall,
    ),
  );

  static ThemeData get darkThemeData => ThemeData(
    scaffoldBackgroundColor: AppColors.scaffoldBackgroundColor,
    focusColor: AppColors.focueButtonColor,
    unselectedWidgetColor: AppColors.unFocuButtonColor,
    primaryColor: AppColors.primaryColorDark,
    textTheme: TextTheme(
      displayLarge: TextStyles.textStyleDisplayLargeDark,
      displayMedium: TextStyles.textStyleDisplayMediumDark,
      displaySmall: TextStyles.textStyleDisplaySmallDark,
      titleLarge: TextStyles.textStyleTitleLargeDark,
      titleMedium: TextStyles.textStyleTitleMediumDark,
      titleSmall: TextStyles.textStyleTitleSmallDark,
      bodyLarge: TextStyles.textStyleBodyLargeDark,
      bodyMedium: TextStyles.textStyleBodyMediumDark,
      bodySmall: TextStyles.textStyleBodySmallDark,
    ),
  );
}
