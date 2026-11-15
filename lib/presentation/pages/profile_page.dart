import 'package:cached_network_image/cached_network_image.dart';
import 'package:carcentric/core/app_providers/app_theme_data_provider.dart';
import 'package:carcentric/core/app_providers/app_theme_provider.dart';
import 'package:carcentric/core/configs/appconfig.dart';
import 'package:carcentric/presentation/pages/edit_profile_page.dart';
import 'package:carcentric/presentation/pages/home_page.dart';
import 'package:carcentric/presentation/pages/login_page.dart';
import 'package:carcentric/presentation/providers/auth_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class ProfilePage extends ConsumerWidget {
  static const String path = '/profile';
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authProvider);
    ref.listen(authProvider, (prev, next) {
      if (next.isAuthenticated == false && next.authState == .logoutSuccess) {
        logout(context);
      }
    });

    final theme = ref.read(appThemeDataProvider);
    final themeState = ref.watch(appThemeDataProvider);

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: .symmetric(horizontal: 16.w),
            child: Column(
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
                    leading: Text("Theme", style: theme.textTheme.titleSmall),
                    trailing: Switch.adaptive(
                      padding: .zero,
                      value: themeState.brightness == .dark,
                      onChanged: (v) {
                        ref.read(appThemeProvider.notifier).toggleTheme();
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
                      child: Text("Login", style: theme.textTheme.titleSmall),
                    ),
                  ),
                ListTile(
                  contentPadding: .zero,
                  leading: TextButton(
                    style: ElevatedButton.styleFrom(padding: .zero),
                    onPressed: () {
                      context.push(EditProfilePage.path);
                    },
                    child: Text("Profile", style: theme.textTheme.titleSmall),
                  ),
                ),

                0.4.sh.verticalSpace,

                if (authState.isAuthenticated)
                  ListTile(
                    contentPadding: .zero,
                    leading: TextButton(
                      style: ElevatedButton.styleFrom(padding: .zero),
                      onPressed: () {
                        ref.read(authProvider.notifier).logout();
                      },
                      child: Text("Logout", style: theme.textTheme.titleSmall),
                    ),
                  ),
              ],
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
