import 'package:carcentric/core/app_providers/app_theme_data_provider.dart';
import 'package:carcentric/core/constants/app_colors.dart';
import 'package:carcentric/core/constants/enums.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SignupPage extends ConsumerWidget {
  static const String path = '/SignupPage';

  final TabController tabController;

  const SignupPage({super.key, required this.tabController});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = ref.read(appThemeDataProvider);
    return Column(
      mainAxisAlignment: .end,
      children: [
        Container(
          alignment: .bottomCenter,
          decoration: BoxDecoration(
            borderRadius: .only(
              topLeft: Radius.circular(24.r),
              topRight: Radius.circular(24.r),
            ),
            color: AppColors.containerBackroundColor,
          ),
          child: Column(
            children: [
              Padding(
                padding: .only(top: 16.h),
                child: Align(
                  alignment: .topStart,
                  child: TextButton.icon(
                    style: ElevatedButton.styleFrom(
                      foregroundColor: AppColors.whiteColor,
                    ),
                    onPressed: () {
                      tabController.animateTo(0);
                    },
                    icon: Icon(Icons.arrow_back_ios_rounded),
                    label: Text(
                      'Back',
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: AppColors.whiteColor,
                      ),
                    ),
                  ),
                ),
              ),
              Center(
                child: Padding(
                  padding: .all(16.h),
                  child: Text('Register', style: theme.textTheme.displaySmall),
                ),
              ),

              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  spacing: 8.h,
                  children: [
                    TextField(decoration: InputDecoration(hintText: 'Name')),
                    TextField(
                      decoration: InputDecoration(hintText: 'Username'),
                    ),
                    TextField(
                      decoration: InputDecoration(hintText: 'Password'),
                      obscureText: true,
                    ),
                    DropdownButtonFormField(
                      hint: Text('Role', style: theme.textTheme.bodySmall),
                      dropdownColor: AppColors.containerBackroundColor,
                      items: Role.values
                          .map(
                            (item) => DropdownMenuItem(
                              value: item.role,
                              child: Text(
                                item.role,
                                style: theme.textTheme.bodySmall?.copyWith(
                                  color: AppColors.whiteColor,
                                ),
                              ),
                            ),
                          )
                          .toList(),
                      onChanged: (value) {},
                    ),
                    16.verticalSpace,
                    ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        minimumSize: Size(double.infinity, 42.h),
                      ),
                      child: Text('Signup'),
                    ),
                  ],
                ),
              ),

              32.verticalSpace,
            ],
          ),
        ),
      ],
    );
  }
}
