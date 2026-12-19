import 'package:equatable/equatable.dart';
import 'package:material_ui/material_ui.dart';

class AppLanguageState extends Equatable {
  final Locale locale;

  const AppLanguageState({required this.locale});

  const AppLanguageState.fa() : locale = const Locale('fa');
  const AppLanguageState.ps() : locale = const Locale('ps');
  const AppLanguageState.en() : locale = const Locale('en');

  AppLang get lang => AppLang.values.firstWhere(
    (l) => l.name == locale.languageCode,
    orElse: () => AppLang.fa,
  );

  @override
  List<Object?> get props => [locale];
}

enum AppLang { fa, ps, en }
