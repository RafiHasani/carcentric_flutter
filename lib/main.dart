import 'package:carcentric_flutter/core/app_providers/app_theme_state.dart';
import 'package:carcentric_flutter/core/configs/router_config.dart';
import 'package:carcentric_flutter/core/configs/theme_data.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

void main() {
  runApp(const ProviderScope(child: MainApp()));
}

class MainApp extends ConsumerWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final appTheme = ref.watch(appThemeProvider);
    return ScreenUtilInit(
      designSize: const Size(360, 690),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (_, child) {
        return MaterialApp.router(
          title: 'CarCentric',
          debugShowCheckedModeBanner: false,
          routerConfig: routerConfig,
          theme: AppTheme.lightThemeData,
          darkTheme: AppTheme.darkThemeData,
          themeMode: .light, //appTheme,
        );
      },
    );
  }
}
