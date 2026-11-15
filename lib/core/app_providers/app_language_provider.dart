import 'package:carcentric/core/app_providers/shared_pref_provider.dart';
import 'package:carcentric/core/constants/contants.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class AppLanguageProvider extends Notifier<Locale> {
  @override
  Locale build() {
    return Locale('fa');
  }

  Locale getLocal() {
    return state;
  }

  Future<void> setLanguage(Locale local) async {
    final prefs = ref.read(sharedPreferencesProvider);
    await prefs.setString(Constants.appLanguage, local.languageCode);
    state = local;
  }
}

final appLangProvider = NotifierProvider<AppLanguageProvider, Locale>(
  AppLanguageProvider.new,
);

enum AppLang { fa, ps, en }
