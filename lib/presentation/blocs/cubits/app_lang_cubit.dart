import 'package:carcentric/core/constants/contants.dart';
import 'package:carcentric/presentation/blocs/states/app_lang_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AppLanguageCubit extends Cubit<AppLanguageState> {
  final SharedPreferences prefs;

  AppLanguageCubit({required this.prefs})
    : super(AppLanguageState(locale: _initialLocale(prefs)));

  static Locale _initialLocale(SharedPreferences prefs) {
    final code = prefs.getString(Constants.appLanguage);
    if (code == null) return const Locale('fa');
    return Locale(code);
  }

  Locale getLocal() => state.locale;

  Future<void> setLanguage(Locale locale) async {
    await prefs.setString(Constants.appLanguage, locale.languageCode);
    emit(AppLanguageState(locale: locale));
  }
}
