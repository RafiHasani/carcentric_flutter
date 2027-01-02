import 'package:carcentric/core/injections/service_locator.dart';
import 'package:carcentric/core/network_service/dio_service.dart';
import 'package:carcentric/domain/repositories/auth_repo.dart';
import 'package:carcentric/domain/repositories/car_repo.dart';
import 'package:carcentric/domain/repositories/home_repo.dart';
import 'package:carcentric/domain/repositories/search_repo.dart';
import 'package:carcentric/data/place_service.dart';
import 'package:carcentric/presentation/blocs/cubits/app_lang_cubit.dart';
import 'package:carcentric/presentation/blocs/cubits/app_tab_cubit.dart';
import 'package:carcentric/presentation/blocs/cubits/app_theme_cubit.dart';
import 'package:carcentric/presentation/blocs/cubits/auth_cubit.dart';
import 'package:carcentric/presentation/blocs/cubits/car_cubit.dart';
import 'package:carcentric/presentation/blocs/cubits/home_page_cubit.dart';
import 'package:carcentric/presentation/blocs/cubits/network_cubit.dart';
import 'package:carcentric/presentation/blocs/cubits/search_cubit.dart';
import 'package:carcentric/presentation/blocs/cubits/timer_cubit.dart';
import 'package:carcentric/presentation/blocs/states/app_lang_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AppProviders {
  AppProviders._();

  static Widget root({required Widget child}) {
    return MultiRepositoryProvider(
      providers: [
        // Core services (already created by ServiceLocator)
        RepositoryProvider<SharedPreferences>.value(
          value: ServiceLocator.prefs,
        ),
        RepositoryProvider<NetworkStatusCubit>.value(
          value: ServiceLocator.networkCubit,
        ),
        RepositoryProvider<AppLanguageCubit>.value(
          value: ServiceLocator.languageCubit,
        ),
        RepositoryProvider<DioService>.value(value: ServiceLocator.dioService),

        // Repositories
        RepositoryProvider<AuthRepo>.value(value: ServiceLocator.authRepo),
        RepositoryProvider<CarRepo>.value(value: ServiceLocator.carRepo),
        RepositoryProvider<HomeRepo>.value(value: ServiceLocator.homeRepo),
        RepositoryProvider<SearchRepo>.value(value: ServiceLocator.searchRepo),
        RepositoryProvider<PlaceService>.value(
          value: ServiceLocator.placeService,
        ),
      ],
      child: MultiBlocProvider(
        providers: [
          // App-lifetime cubits
          BlocProvider<NetworkStatusCubit>.value(
            value: ServiceLocator.networkCubit,
          ),
          BlocProvider<AppLanguageCubit>.value(
            value: ServiceLocator.languageCubit,
          ),
          BlocProvider<AppThemeCubit>(
            create: (context) => AppThemeCubit(
              appLang: _langFrom(context.read<AppLanguageCubit>().state.locale),
            ),
          ),
          BlocProvider<AuthCubit>.value(value: ServiceLocator.authCubit),
          BlocProvider<AppTabCubit>(create: (_) => AppTabCubit()),

          BlocProvider<HomePageCubit>(
            create: (context) => HomePageCubit(
              repo: context.read<HomeRepo>(),
              prefs: context.read<SharedPreferences>(),
            ),
          ),
          BlocProvider<CarCubit>(
            create: (context) => CarCubit(repo: context.read<CarRepo>()),
          ),
        ],
        child: child,
      ),
    );
  }

  // /// Per-route wrapper for cubits that should be auto-disposed
  // /// (equivalent to Riverpod's `.autoDispose`).
  // static Widget homePage({required Widget child}) {
  //   return BlocProvider(
  //     create: (context) => HomePageCubit(
  //       prefs: context.read<SharedPreferences>(),
  //       repo: context.read<HomeRepo>(),
  //     ),
  //     child: child,
  //   );
  // }

  // static Widget searchPage({required Widget child}) {
  //   return BlocProvider(
  //     create: (context) => SearchCubit(
  //       repo: context.read<SearchRepo>(),
  //       prefs: context.read<SharedPreferences>(),
  //     ),
  //     child: child,
  //   );
  // }

  static Widget timer({required Widget child, int initialSeconds = 180}) {
    return BlocProvider(
      create: (_) => TimerCubit(initialSeconds: initialSeconds),
      child: child,
    );
  }

  static AppLang _langFrom(Locale locale) {
    return AppLang.values.firstWhere(
      (l) => l.name == locale.languageCode,
      orElse: () => AppLang.fa,
    );
  }
}
