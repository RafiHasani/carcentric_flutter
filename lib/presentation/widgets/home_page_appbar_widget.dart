import 'package:cached_network_image/cached_network_image.dart';
import 'package:carcentric/core/configs/appconfig.dart';
import 'package:carcentric/presentation/blocs/cubits/app_theme_cubit.dart';
import 'package:carcentric/presentation/blocs/cubits/auth_cubit.dart';
import 'package:carcentric/presentation/blocs/states/app_theme_state.dart';
import 'package:carcentric/presentation/blocs/states/auth_state.dart';
import 'package:carcentric/presentation/pages/add_car_page.dart';
import 'package:carcentric/presentation/pages/login_page.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class HomePageAppbarWidget extends StatelessWidget {
  const HomePageAppbarWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AppThemeCubit, AppThemeDataState>(
      builder: (context, themeState) {
        final theme = themeState.themeData;

        return BlocBuilder<AuthCubit, AuthProviderState>(
          builder: (context, authState) {
            return Padding(
              padding: .symmetric(horizontal: 16.w),
              child: Row(
                mainAxisAlignment: .spaceBetween,
                crossAxisAlignment: .center,
                children: [
                  Row(
                    spacing: 8.w,
                    children: [
                      CircleAvatar(
                        radius: 20.r,
                        backgroundImage: CachedNetworkImageProvider(
                          authState.user?.avatar ?? '',
                        ),
                      ),
                      Column(
                        crossAxisAlignment: .start,
                        mainAxisAlignment: .center,
                        children: [
                          Text(
                            Appconfig().getGreetingMsg(),
                            style: theme.textTheme.bodySmall,
                          ),
                          if (authState.isAuthenticated)
                            Text(
                              authState.user?.name ?? 'Guest',
                              style: theme.textTheme.titleMedium,
                              overflow: .ellipsis,
                            ),
                          if (!authState.isAuthenticated)
                            Text(
                              'Guest',
                              style: theme.textTheme.titleMedium,
                              overflow: .ellipsis,
                            ),
                        ],
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      IconButton.outlined(
                        onPressed: () {
                          context.read<AppThemeCubit>().toggleTheme();
                        },
                        icon: Icon(Icons.notifications_on_outlined),
                      ),
                      IconButton.outlined(
                        onPressed: () {
                          if (Appconfig().user != null) {
                            context.push(AddCarPage.path);
                          } else {
                            context.push(LoginPage.path);
                          }
                        },
                        icon: Row(
                          children: [
                            Icon(Icons.car_rental_outlined),
                            Icon(Icons.add),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }
}
