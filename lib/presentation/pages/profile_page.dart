import 'package:cached_network_image/cached_network_image.dart';
import 'package:carcentric/core/configs/appconfig.dart';
import 'package:carcentric/presentation/blocs/cubits/app_theme_cubit.dart';
import 'package:carcentric/presentation/blocs/cubits/auth_cubit.dart';
import 'package:carcentric/presentation/blocs/states/app_theme_state.dart';
import 'package:carcentric/presentation/blocs/states/auth_state.dart';
import 'package:carcentric/presentation/pages/edit_profile_page.dart';
import 'package:carcentric/presentation/pages/home_page.dart';
import 'package:carcentric/presentation/pages/login_page.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class ProfilePage extends StatelessWidget {
  static const String path = '/profile';
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocListener(
      listeners: [
        BlocListener<AuthCubit, AuthProviderState>(
          listener: (context, authState) {
            if (!authState.isAuthenticated &&
                authState.authState == AuthState.logoutSuccess) {
              logout(context);
            }
          },
        ),
      ],
      child: Scaffold(
        body: SafeArea(
          child: SingleChildScrollView(
            child: Padding(
              padding: .symmetric(horizontal: 16.w),
              child: BlocBuilder<AppThemeCubit, AppThemeDataState>(
                builder: (context, themeState) {
                  final theme = themeState.themeData;

                  return BlocBuilder<AuthCubit, AuthProviderState>(
                    builder: (context, authState) {
                      return Column(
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

                          Divider(),

                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: ListTile(
                              contentPadding: .zero,
                              leading: Text(
                                "Theme",
                                style: theme.textTheme.titleSmall,
                              ),
                              trailing: Switch.adaptive(
                                padding: .zero,
                                value: themeState.themeMode == .dark,
                                onChanged: (v) {
                                  context.read<AppThemeCubit>().toggleTheme();
                                },
                              ),
                            ),
                          ),

                          if (!authState.isAuthenticated)
                            ListTile(
                              contentPadding: .zero,
                              leading: TextButton(
                                style: ElevatedButton.styleFrom(padding: .zero),
                                onPressed: () {
                                  context.push(LoginPage.path);
                                },
                                child: Text(
                                  "Login",
                                  style: theme.textTheme.titleSmall,
                                ),
                              ),
                            ),

                          ListTile(
                            contentPadding: .zero,
                            leading: TextButton(
                              style: ElevatedButton.styleFrom(padding: .zero),
                              onPressed: () {
                                context.push(EditProfilePage.path);
                              },
                              child: Text(
                                "Profile",
                                style: theme.textTheme.titleSmall,
                              ),
                            ),
                          ),

                          0.4.sh.verticalSpace,

                          if (authState.isAuthenticated)
                            ListTile(
                              contentPadding: .zero,
                              leading: TextButton(
                                style: ElevatedButton.styleFrom(padding: .zero),
                                onPressed: () {
                                  context.read<AuthCubit>().logout();
                                },
                                child: Text(
                                  "Logout",
                                  style: theme.textTheme.titleSmall,
                                ),
                              ),
                            ),
                        ],
                      );
                    },
                  );
                },
              ),
            ),
          ),
        ),
      ),
    );
  }

  void logout(BuildContext context) {
    context.go(HomePage.path);
  }
}
