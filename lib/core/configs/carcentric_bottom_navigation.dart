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
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            ClipRRect(
              clipBehavior: Clip.hardEdge,
              borderRadius: BorderRadiusGeometry.circular(56.r),
              child: Container(
                height: 56.h,
                width: 0.7.sw,
                color: Colors.grey.shade400,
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
    return IconButton.filledTonal(
      style: IconButton.styleFrom(
        backgroundColor: isFocused ? Colors.amberAccent : Colors.grey,
      ),
      onPressed: onPressed,
      icon: Icon(icon, size: 28.r),
    );
  }
}
