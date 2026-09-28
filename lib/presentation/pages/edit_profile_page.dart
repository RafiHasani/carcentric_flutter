import 'package:cached_network_image/cached_network_image.dart';
import 'package:carcentric/core/app_providers/app_theme_data_provider.dart';
import 'package:carcentric/core/configs/appconfig.dart';
import 'package:carcentric/presentation/providers/auth_provider.dart';
import 'package:carcentric/presentation/widgets/custom_appbar_widget.dart';
import 'package:carcentric/presentation/widgets/hide_keyboard_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class EditProfilePage extends ConsumerWidget {
  static const String path = '/EditProfilePage';
  const EditProfilePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = ref.read(appThemeDataProvider);
    final authState = ref.watch(authProvider);

    final provider = ref.read(authProvider.notifier);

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
                      if (authState.updateProfileImage == null)
                        Center(
                          child: CircleAvatar(
                            radius: 42.r,
                            backgroundImage: CachedNetworkImageProvider(
                              Appconfig().user?.avatar ?? '',
                            ),
                          ),
                        ),
                      if (authState.updateProfileImage != null)
                        Center(
                          child: CircleAvatar(
                            radius: 42.r,
                            backgroundImage: Image.file(
                              authState.updateProfileImage!,
                              fit: .contain,
                            ).image,
                          ),
                        ),
                      Align(
                        alignment: .bottomCenter,
                        child: InkWell(
                          onTap: () {
                            provider.updateProfilePhoto();
                          },
                          child: Container(
                            padding: .symmetric(horizontal: 18.w),
                            margin: .only(bottom: 8.h),
                            decoration: BoxDecoration(
                              color: theme.canvasColor,
                              borderRadius: .only(
                                bottomLeft: .circular(16.r),
                                bottomRight: .circular(16.r),
                              ),
                            ),

                            child: Text(
                              'Edit',
                              style: theme.textTheme.bodyMedium?.copyWith(
                                color: theme.colorScheme.onSecondaryFixed,
                              ),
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
