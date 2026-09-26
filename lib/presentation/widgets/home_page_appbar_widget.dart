import 'package:carcentric/core/app_providers/app_theme_data_provider.dart';
import 'package:carcentric/core/app_providers/app_theme_provider.dart';
import 'package:carcentric/core/configs/appconfig.dart';
import 'package:carcentric/presentation/pages/add_car_page.dart';
import 'package:carcentric/presentation/pages/login_page.dart';
import 'package:carcentric/presentation/providers/auth_provider.dart';
import 'package:carcentric/presentation/widgets/cache_network_image_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class HomePageAppbarWidget extends ConsumerWidget {
  const HomePageAppbarWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = ref.watch(appThemeDataProvider);
    final authState = ref.watch(authProvider);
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
                child: CachedNetworkImageWidget(
                  image: authState.user?.avatar ?? '',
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
                  ref.read(appThemeProvider.notifier).toggleTheme();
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
                  children: [Icon(Icons.car_rental_outlined), Icon(Icons.add)],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
