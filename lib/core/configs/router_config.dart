import 'package:carcentric/core/configs/carcentric_bottom_navigation.dart';
import 'package:carcentric/core/models/car_model.dart';
import 'package:carcentric/domain/models/car_dto.dart';
import 'package:carcentric/domain/repositories/car_repo.dart';
import 'package:carcentric/domain/repositories/home_repo.dart';
import 'package:carcentric/domain/repositories/search_repo.dart';
import 'package:carcentric/presentation/blocs/cubits/car_cubit.dart';
import 'package:carcentric/presentation/blocs/cubits/home_page_cubit.dart';
import 'package:carcentric/presentation/blocs/cubits/search_cubit.dart';
import 'package:carcentric/presentation/pages/add_car_page.dart';
import 'package:carcentric/presentation/pages/add_car_specs_page.dart';
import 'package:carcentric/presentation/pages/car_details_page.dart';
import 'package:carcentric/presentation/pages/edit_profile_page.dart';
import 'package:carcentric/presentation/pages/home_page.dart';
import 'package:carcentric/presentation/pages/login_page.dart';
import 'package:carcentric/presentation/pages/map_page.dart';
import 'package:carcentric/presentation/pages/profile_page.dart';
import 'package:carcentric/presentation/pages/search_page.dart';
import 'package:carcentric/presentation/pages/splash_page.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';

final _rootNavigatorKey = GlobalKey<NavigatorState>();
final _sectionNavigatorKey = GlobalKey<NavigatorState>();

final routerConfig = GoRouter(
  navigatorKey: _rootNavigatorKey,
  initialLocation: SplashPage.path,
  redirect: (context, state) {
    return null;
  },
  routes: [
    StatefulShellRoute.indexedStack(
      builder: (context, state, navigationShell) {
        return CarCentricBottomNavigation(navigationShell: navigationShell);
      },

      branches: [
        StatefulShellBranch(
          navigatorKey: _sectionNavigatorKey,
          routes: [
            GoRoute(
              path: HomePage.path,
              builder: (BuildContext context, GoRouterState state) =>
                  BlocProvider(
                    create: (context) => HomePageCubit(
                      repo: context.read<HomeRepo>(),
                      prefs: context.read<SharedPreferences>(),
                    ),
                    child: const HomePage(),
                  ),
              routes: [
                // GoRoute(
                //   path: AddCarPage.path,
                //   builder: (BuildContext context, GoRouterState state) {
                //     return AddCarPage();
                // return MultiBlocProvider(
                //   providers: [
                //     BlocProvider<HomePageCubit>(
                //       create: (BuildContext context) => HomePageCubit(
                //         repo: context.read<HomeRepo>(),
                //         prefs: context.read<SharedPreferences>(),
                //       ),
                //     ),
                //     BlocProvider<CarCubit>(
                //       create: (BuildContext context) =>
                //           CarCubit(repo: context.read<CarRepo>()),
                //     ),
                //   ],
                //   child: AddCarPage(),
                // );
                // },
                // routes: [
                //   GoRoute(
                //     path: AddCarSpecsPage.path,
                //     builder: (BuildContext context, GoRouterState state) {
                //       return AddCarSpecsPage();
                //     },
                //   ),
                // ],
                // ),
                GoRoute(
                  path: CarDetailsPage.path,
                  builder: (BuildContext context, GoRouterState state) {
                    final car = state.extra as CarModel;
                    return CarDetailsPage(car: car);
                  },
                  routes: [],
                ),
              ],
            ),
          ],
        ),

        StatefulShellBranch(
          routes: [
            GoRoute(
              // The screen to display as the root in the first tab of the
              // bottom navigation bar.
              path: SearchPage.path,
              builder: (BuildContext context, GoRouterState state) =>
                  BlocProvider(
                    create: (context) => SearchCubit(
                      repo: context.read<SearchRepo>(),
                      prefs: context.read<SharedPreferences>(),
                    ),
                    child: SearchPage(),
                  ),

              routes: [
                // // The details screen to display stacked on navigator of the
                // // first tab. This will cover screen A but not the application
                // // shell (bottom navigation bar).
                // GoRoute(
                //   path: 'details',
                //   builder: (BuildContext context, GoRouterState state) =>
                //       const DetailsScreen(label: 'A'),
                // ),
              ],
            ),
          ],
        ),

        StatefulShellBranch(
          routes: [
            GoRoute(
              // The screen to display as the root in the first tab of the
              // bottom navigation bar.
              path: MapPage.path,
              builder: (BuildContext context, GoRouterState state) => MapPage(),
              routes: [
                // // The details screen to display stacked on navigator of the
                // // first tab. This will cover screen A but not the application
                // // shell (bottom navigation bar).
                // GoRoute(
                //   path: 'details',
                //   builder: (BuildContext context, GoRouterState state) =>
                //       const DetailsScreen(label: 'A'),
                // ),
              ],
            ),
          ],
        ),

        StatefulShellBranch(
          routes: [
            GoRoute(
              // The screen to display as the root in the first tab of the
              // bottom navigation bar.
              path: ProfilePage.path,
              builder: (BuildContext context, GoRouterState state) =>
                  const ProfilePage(),
              routes: [
                // // The details screen to display stacked on navigator of the
                // // first tab. This will cover screen A but not the application
                // // shell (bottom navigation bar).
                // GoRoute(
                //   path: 'details',
                //   builder: (BuildContext context, GoRouterState state) =>
                //       const DetailsScreen(label: 'A'),
                // ),
              ],
            ),
          ],
        ),
      ],
    ),
    ...routes,
  ],
);

final routes = [
  GoRoute(
    path: SplashPage.path,
    builder: (context, state) {
      return SplashPage();
    },
  ),
  GoRoute(
    path: CarDetailsPage.path,
    builder: (context, state) {
      final car = state.extra as CarModel;
      return CarDetailsPage(car: car);
    },
  ),

  GoRoute(
    path: LoginPage.path,
    builder: (context, state) {
      return LoginPage();
    },
  ),

  GoRoute(
    path: EditProfilePage.path,
    builder: (context, state) {
      return EditProfilePage();
    },
  ),

  GoRoute(
    path: AddCarPage.path,
    builder: (context, state) {
      return AddCarPage();
    },
  ),

  GoRoute(
    path: AddCarSpecsPage.path,
    builder: (context, state) {
      final dto = state.extra as CreateCarDto;
      return AddCarSpecsPage(dto: dto);
    },
  ),
];
