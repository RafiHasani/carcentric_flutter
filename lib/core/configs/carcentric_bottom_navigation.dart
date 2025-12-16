import 'package:carcentric_flutter/core/constants/app_colors.dart';
import 'package:carcentric_flutter/core/utils/context_extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class CarCentricBottomNavigation extends StatelessWidget {
  final StatefulNavigationShell navigationShell;
  const CarCentricBottomNavigation({super.key, required this.navigationShell});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      body: navigationShell,
      bottomNavigationBar: Padding(
        padding: EdgeInsets.all(24.h),
        child: Row(
          mainAxisAlignment: .center,
          mainAxisSize: .min,
          children: [
            ClipRRect(
              clipBehavior: Clip.hardEdge,
              borderRadius: .circular(56.r),
              child: Container(
                height: 56.h,
                width: 0.7.sw,
                color: context.isLightTheme
                    ? AppColors.containerBackroundColorLight
                    : AppColors.containerBackroundColor,

                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Spacer(),
                    BottomNavButtons(
                      isFocused: navigationShell.currentIndex == 0,
                      onPressed: () {
                        navigationShell.goBranch(0);
                      },
                      icon: Icons.home_outlined,
                    ),
                    Spacer(),
                    BottomNavButtons(
                      isFocused: navigationShell.currentIndex == 1,
                      onPressed: () {
                        navigationShell.goBranch(1);
                      },
                      icon: Icons.search_outlined,
                    ),
                    Spacer(),
                    BottomNavButtons(
                      isFocused: navigationShell.currentIndex == 2,
                      onPressed: () {
                        navigationShell.goBranch(2);
                      },
                      icon: Icons.map_outlined,
                    ),
                    Spacer(),
                    BottomNavButtons(
                      isFocused: navigationShell.currentIndex == 3,
                      onPressed: () {
                        navigationShell.goBranch(3);
                      },
                      icon: Icons.person_outlined,
                    ),
                    Spacer(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class BottomNavButtons extends StatelessWidget {
  const BottomNavButtons({
    super.key,
    required this.isFocused,
    required this.onPressed,
    required this.icon,
  });

  final bool isFocused;
  final VoidCallback onPressed;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return IconButton.filledTonal(
      padding: .all(12.r),
      style: IconButton.styleFrom(
        backgroundColor: isFocused
            ? theme.focusColor
            : AppColors.unFocuButtonColor,
        foregroundColor: isFocused ? Colors.black : AppColors.iconColor,
      ),
      onPressed: onPressed,
      icon: Icon(icon, size: 24.r),
    );
  }
}
