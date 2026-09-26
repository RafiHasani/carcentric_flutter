import 'dart:io';

import 'package:carcentric/core/app_providers/app_theme_data_provider.dart';
import 'package:carcentric/presentation/providers/auth_provider.dart';
import 'package:carcentric/presentation/widgets/cache_network_image_widget.dart';
import 'package:carcentric/presentation/widgets/custom_appbar_widget.dart';
import 'package:carcentric/presentation/widgets/hide_keyboard_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class EditProfilePage extends ConsumerWidget {
  static const String path = '/EditProfilePage';
  EditProfilePage({super.key});

  File? file;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = ref.read(appThemeDataProvider);
    final authState = ref.watch(authProvider);
    return Scaffold(
      appBar: CustomAppBarWidget(
        title: 'Edit Profile',
        action: [],
        backButton: () {},
      ),
      body: HideKeyboardWidget(
        child: Padding(
          padding: .all(8.r),
          child: Column(
            spacing: 4.h,
            children: [
              24.verticalSpace,
              Center(
                child: Container(
                  height: 100.h,
                  width: 100.w,
                  alignment: .topCenter,
                  child: Stack(
                    clipBehavior: .hardEdge,
                    children: [
                      Center(
                        child: CircleAvatar(
                          radius: 42.r,
                          child: CachedNetworkImageWidget(
                            image: authState.user?.avatar ?? '',
                          ),
                        ),
                      ),
                      if (file != null)
                        Center(
                          child: CircleAvatar(
                            radius: 42.r,
                            child: Image.file(File('')),
                          ),
                        ),
                      Align(
                        alignment: .bottomCenter,
                        child: TextButton(
                          onPressed: () {},
                          child: Text(
                            'Edit',
                            style: theme.textTheme.bodyMedium?.copyWith(
                              color: theme.colorScheme.onInverseSurface,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              TextFormField(decoration: InputDecoration(hintText: 'Name')),
              TextFormField(decoration: InputDecoration(hintText: 'Phone')),
              TextFormField(decoration: InputDecoration(hintText: 'Address 1')),
              TextFormField(decoration: InputDecoration(hintText: 'Address 2')),
              8.verticalSpace,
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  minimumSize: Size(double.infinity, 42.h),
                ),
                onPressed: () {},
                child: Text('Update'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
