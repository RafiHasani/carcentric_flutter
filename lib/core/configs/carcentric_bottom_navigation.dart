import 'package:carcentric/core/constants/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class CarCentricBottomNavigation extends ConsumerWidget {
  final StatefulNavigationShell navigationShell;
  const CarCentricBottomNavigation({super.key, required this.navigationShell});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      primary: true,
      extendBody: true,
      extendBodyBehindAppBar: true,
      body: navigationShell,
      bottomNavigationBar: SafeArea(
        child: Row(
          mainAxisSize: .min,
          mainAxisAlignment: .center,
          children: [
            Card(
              shape: RoundedRectangleBorder(borderRadius: .circular(56.r)),
              color: AppColors.containerBackroundColorLight,
              child: Padding(
                padding: .symmetric(horizontal: 4.w, vertical: 4.h),
                child: Row(
                  spacing: 8.w,
                  children: [
                    BottomNavButtons(
                      isFocused: navigationShell.currentIndex == 0,
                      onPressed: () {
                        navigationShell.goBranch(0);
                      },
                      icon: Icons.home_outlined,
                    ),
                    BottomNavButtons(
                      isFocused: navigationShell.currentIndex == 1,
                      onPressed: () {
                        navigationShell.goBranch(1);
                      },
                      icon: Icons.search_outlined,
                    ),

                    BottomNavButtons(
                      isFocused: navigationShell.currentIndex == 2,
                      onPressed: () {
                        navigationShell.goBranch(2);
                      },
                      icon: Icons.map_outlined,
                    ),
                    BottomNavButtons(
                      isFocused: navigationShell.currentIndex == 3,
                      onPressed: () {
                        navigationShell.goBranch(3);
                      },
                      icon: Icons.person_outlined,
                    ),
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
