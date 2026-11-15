import 'package:carcentric/core/constants/app_colors.dart';
import 'package:carcentric/core/constants/text_styles.dart';
import 'package:material_ui/material_ui.dart';

class AppTheme {
  static ThemeData get lightThemeData => ThemeData(
    useMaterial3: true,
    scaffoldBackgroundColor: AppColors.scaffoldBackgroundColorLight,
    focusColor: AppColors.focueMenuColor,
    unselectedWidgetColor: AppColors.unFocuButtonColorLigth,
    primaryColorLight: AppColors.blackColor,
    primaryColor: AppColors.primaryColorLight,
    textTheme: _lightTextTheme,
    inputDecorationTheme: inputFormThemeLight,
    appBarTheme: appBarTheme,
    iconButtonTheme: _iconButtonThemelight,
    hintColor: AppColors.lightHintColor,
    colorScheme: colorSchemeLight,
  );

  static ThemeData get darkThemeData => ThemeData(
    useMaterial3: true,
    scaffoldBackgroundColor: AppColors.scaffoldBackgroundColor,
    focusColor: AppColors.focueMenuColorLight,
    unselectedWidgetColor: AppColors.unFocuButtonColor,
    primaryColor: AppColors.primaryColorDark,
    textTheme: _darkTextTheme,
    inputDecorationTheme: inputFormThemeDark,
    appBarTheme: appBarThemeLight,
    iconButtonTheme: _iconButtonThemeDark,
    hintColor: AppColors.darkHintColor,
    colorScheme: colorSchemeDark,
  );

  static final AppBarTheme appBarTheme = AppBarTheme(
    backgroundColor: AppColors.scaffoldBackgroundColorLight,
    foregroundColor: AppColors.whiteColor,
    surfaceTintColor: Colors.transparent,
    scrolledUnderElevation: 0,
    elevation: 0,
  );

  static final AppBarTheme appBarThemeLight = AppBarTheme(
    backgroundColor: AppColors.scaffoldBackgroundColor,
    foregroundColor: AppColors.whiteColor,
    surfaceTintColor: Colors.transparent,
    scrolledUnderElevation: 0,
    elevation: 0,
  );

  static final TextTheme _lightTextTheme = TextTheme(
    displayLarge: TextStyles.textStyleDisplayLarge,
    displayMedium: TextStyles.textStyleDisplayMedium,
    displaySmall: TextStyles.textStyleDisplaySmall,
    titleLarge: TextStyles.textStyleTitleLarge,
    titleMedium: TextStyles.textStyleTitleMedium,
    titleSmall: TextStyles.textStyleTitleSmall,
    bodyLarge: TextStyles.textStyleBodyLarge,
    bodyMedium: TextStyles.textStyleBodyMedium,
    bodySmall: TextStyles.textStyleBodySmall,
    headlineLarge: TextStyles.textStyleHeadlineLarge,
    headlineMedium: TextStyles.textStyleHeadlineMedium,
    headlineSmall: TextStyles.textStyleHeadlineSmall,
  );

  static final TextTheme _darkTextTheme = TextTheme(
    displayLarge: TextStyles.textStyleDisplayLargeDark,
    displayMedium: TextStyles.textStyleDisplayMediumDark,
    displaySmall: TextStyles.textStyleDisplaySmallDark,
    titleLarge: TextStyles.textStyleTitleLargeDark,
    titleMedium: TextStyles.textStyleTitleMediumDark,
    titleSmall: TextStyles.textStyleTitleSmallDark,
    bodyLarge: TextStyles.textStyleBodyLargeDark,
    bodyMedium: TextStyles.textStyleBodyMediumDark,
    bodySmall: TextStyles.textStyleBodySmallDark,
    headlineLarge: TextStyles.textStyleHeadlineLargeDark,
    headlineMedium: TextStyles.textStyleHeadlineMediumDark,
    headlineSmall: TextStyles.textStyleHeadlineSmallDark,
  );

  // input decoration Theme data
  static InputDecorationTheme get inputFormThemeLight => InputDecorationTheme(
    hintStyle: _lightTextTheme.bodySmall?.copyWith(
      color: AppColors.lightHintColor,
    ),
    border: OutlineInputBorder(
      borderSide: BorderSide(color: AppColors.inputBorderFocusedColorLight),
      borderRadius: BorderRadius.all(Radius.circular(56.0)),
    ),
    enabledBorder: OutlineInputBorder(
      borderSide: BorderSide(
        color: AppColors.inputBorderFocusedColorLight,
        width: 0.5,
      ),
      borderRadius: BorderRadius.all(Radius.circular(56.0)),
    ),
    focusedBorder: OutlineInputBorder(
      borderSide: BorderSide(color: AppColors.inputBorderFocusedColorLight),
      borderRadius: BorderRadius.all(Radius.circular(56.0)),
    ),
    errorBorder: OutlineInputBorder(
      borderSide: BorderSide(color: Colors.redAccent),
      borderRadius: BorderRadius.all(Radius.circular(56.0)),
    ),
    focusedErrorBorder: OutlineInputBorder(
      borderSide: BorderSide(color: Colors.redAccent),
      borderRadius: BorderRadius.all(Radius.circular(56.0)),
    ),
    disabledBorder: OutlineInputBorder(
      borderSide: BorderSide(color: Colors.grey.shade900),
      borderRadius: BorderRadius.all(Radius.circular(56.0)),
    ),
  );

  static InputDecorationTheme get inputFormThemeDark => InputDecorationTheme(
    hintStyle: _darkTextTheme.bodySmall?.copyWith(
      color: AppColors.darkHintColor,
    ),
    border: OutlineInputBorder(
      borderSide: BorderSide(color: AppColors.inputBorderFocusedColorDark),
      borderRadius: BorderRadius.all(Radius.circular(56.0)),
    ),
    enabledBorder: OutlineInputBorder(
      borderSide: BorderSide(
        color: AppColors.inputBorderFocusedColorDark,
        width: 0.5,
      ),
      borderRadius: BorderRadius.all(Radius.circular(56.0)),
    ),
    focusedBorder: OutlineInputBorder(
      borderSide: BorderSide(color: AppColors.inputBorderFocusedColorDark),
      borderRadius: BorderRadius.all(Radius.circular(56.0)),
    ),
    errorBorder: OutlineInputBorder(
      borderSide: BorderSide(color: Colors.redAccent),
      borderRadius: BorderRadius.all(Radius.circular(56.0)),
    ),
    focusedErrorBorder: OutlineInputBorder(
      borderSide: BorderSide(color: Colors.redAccent),
      borderRadius: BorderRadius.all(Radius.circular(56.0)),
    ),
    disabledBorder: OutlineInputBorder(
      borderSide: BorderSide(color: Colors.grey.shade700),
      borderRadius: BorderRadius.all(Radius.circular(56.0)),
    ),
  );

  static final IconButtonThemeData _iconButtonThemelight = IconButtonThemeData(
    style: IconButton.styleFrom(
      foregroundColor: AppColors.blackColor,
      shape: RoundedSuperellipseBorder(borderRadius: BorderRadius.circular(56)),
    ),
  );

  static final IconButtonThemeData _iconButtonThemeDark = IconButtonThemeData(
    style: IconButton.styleFrom(
      foregroundColor: AppColors.whiteColor,
      shape: RoundedSuperellipseBorder(borderRadius: BorderRadius.circular(56)),
    ),
  );

  static final colorSchemeLight = ColorScheme.light(
    primaryContainer: AppColors.containerBackroundColorLight,
    onSurfaceVariant: AppColors.containerBackroundColorLight,
  );

  static final colorSchemeDark = ColorScheme.dark(
    primaryContainer: AppColors.containerBackroundColor,
    onSurfaceVariant: AppColors.containerBackroundColor,
  );
}
