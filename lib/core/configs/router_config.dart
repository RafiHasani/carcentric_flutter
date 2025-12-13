import 'package:carcentric_flutter/core/configs/carcentric_bottom_navigation.dart';
import 'package:carcentric_flutter/features/home/presentation/pages/home_page.dart';
import 'package:carcentric_flutter/features/map/presentation/pages/map_page.dart';
import 'package:carcentric_flutter/features/profile/presentation/pages/profile_page.dart';
import 'package:carcentric_flutter/features/search/presentation/pages/search_page.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

final _rootNavigatorKey = GlobalKey<NavigatorState>();
final _sectionNavigatorKey = GlobalKey<NavigatorState>();

final routerConfig = GoRouter(
  navigatorKey: _rootNavigatorKey,
  initialLocation: HomePage.path,
  routes: [
    StatefulShellRoute.indexedStack(
      builder: (context, state, navigationShell) {
        return CarCentricBottomNavigation(navigationShell: navigationShell);
      },
      redirect: (context, state) {
        
      },
      branches: [
        StatefulShellBranch(
          navigatorKey: _sectionNavigatorKey,
          routes: [
            GoRoute(
              // The screen to display as the root in the first tab of the
              // bottom navigation bar.
              path: HomePage.path,
              builder: (BuildContext context, GoRouterState state) =>
                  const HomePage(),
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
          navigatorKey: _sectionNavigatorKey,
          routes: [
            GoRoute(
              // The screen to display as the root in the first tab of the
              // bottom navigation bar.
              path: SearchPage.path,
              builder: (BuildContext context, GoRouterState state) =>
                  const SearchPage(),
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
          navigatorKey: _sectionNavigatorKey,
          routes: [
            GoRoute(
              // The screen to display as the root in the first tab of the
              // bottom navigation bar.
              path: MapPage.path,
              builder: (BuildContext context, GoRouterState state) =>
                  const MapPage(),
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
          navigatorKey: _sectionNavigatorKey,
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
  ],
);
