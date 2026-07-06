import 'package:carcentric/core/app_providers/app_theme_data_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProfilePage extends ConsumerWidget {
  static const String path = '/profile';
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = ref.read(appThemeDataProvider);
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
                      backgroundColor: Colors.white,
                      radius: 24.r,
                      backgroundImage: Image.asset(
                        'assets/images/profile.png',
                      ).image,
                    ),

                    Column(
                      crossAxisAlignment: .start,
                      mainAxisAlignment: .center,
                      children: [
                        Text(
                          "Good morning",
                          style: theme.textTheme.bodySmall?.copyWith(
                            fontSize: 9.sp,
                          ),
                        ),
                        Text(
                          "Mohammad Rafi",
                          style: theme.textTheme.titleMedium?.copyWith(
                            fontSize: 12.sp,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
