import 'package:carcentric/core/configs/router_config.dart';
import 'package:carcentric/core/injections/di.dart';
import 'package:carcentric/core/injections/service_locator.dart';
import 'package:carcentric/presentation/blocs/cubits/app_theme_cubit.dart';
import 'package:carcentric/presentation/blocs/states/app_theme_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await dotenv.load();

  // 1. Initialize singletons (prefs, network cubit, language cubit, dio chain, repos, auth)
  await ServiceLocator.init();

  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return AppProviders.root(
      child: ScreenUtilInit(
        designSize: const Size(360, 690),
        minTextAdapt: true,
        splitScreenMode: true,
        builder: (_, child) {
          return const _AppView();
        },
      ),
    );
  }
}

class _AppView extends StatelessWidget {
  const _AppView();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AppThemeCubit, AppThemeDataState>(
      builder: (context, themeState) {
        return MaterialApp.router(
          title: 'CarCentric',
          debugShowCheckedModeBanner: false,
          routerConfig: routerConfig,
          theme: themeState.themeData,
          darkTheme: themeState.themeData,
          themeMode: themeState.themeMode,
        );
      },
    );
  }
}
