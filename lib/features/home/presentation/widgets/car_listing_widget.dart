import 'dart:ui';

import 'package:carcentric/core/app_providers/app_theme_data_provider.dart';
import 'package:carcentric/core/constants/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CarListingWidget extends ConsumerWidget {
  const CarListingWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = ref.read(appThemeDataProvider);
    return SizedBox(
      height: 260.h,
      width: 200.w,
      child: Card(
        clipBehavior: .hardEdge,
        shape: RoundedRectangleBorder(borderRadius: .circular(16.r)),
        child: Stack(
          fit: .loose,
          children: [
            SizedBox(
              height: 260.h,
              width: 200.w,
              child: Image.asset('assets/images/3.jpg', fit: .cover),
            ),

            Padding(
              padding: .all(4.r),
              child: Column(
                mainAxisAlignment: .spaceBetween,
                children: [
                  Stack(
                    children: [
                      Container(
                        height: 32.h,
                        padding: .symmetric(horizontal: 4.w),
                        decoration: BoxDecoration(
                          borderRadius: .circular(24.r),
                          color: Colors.white.withAlpha(50),
                        ),
                        child: ImageFiltered(
                          imageFilter: ImageFilter.blur(sigmaX: 4, sigmaY: 10),
                          child: Center(),
                        ),
                      ),
                      Container(
                        height: 32.h,
                        padding: .symmetric(horizontal: 8.w),
                        child: Row(
                          mainAxisAlignment: .spaceBetween,
                          children: [
                            Row(
                              spacing: 8.w,
                              crossAxisAlignment: .center,
                              mainAxisAlignment: .center,
                              children: [
                                Icon(
                                  Icons.currency_exchange_outlined,
                                  color: AppColors.whiteColor,
                                ),
                                Text('20 \$/h'),
                              ],
                            ),

                            Row(
                              spacing: 8.w,
                              crossAxisAlignment: .center,
                              mainAxisAlignment: .center,
                              children: [
                                Icon(
                                  Icons.speed_outlined,
                                  color: AppColors.whiteColor,
                                ),
                                Text('400 m'),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  Container(
                    padding: .only(left: 8.w, right: 4.w),
                    decoration: BoxDecoration(
                      borderRadius: .circular(24.r),
                      color: AppColors.containerBackroundColor.withAlpha(150),
                    ),
                    child: Row(
                      mainAxisAlignment: .spaceBetween,
                      children: [
                        Text(
                          'Toyota sedan 2026',
                          style: theme.textTheme.titleMedium?.copyWith(
                            color: AppColors.whiteColor,
                          ),
                        ),
                        IconButton.filled(
                          style: IconButton.styleFrom(
                            backgroundColor: AppColors.focueButtonColor,
                            foregroundColor: Colors.black,
                            shape: RoundedRectangleBorder(
                              borderRadius: .circular(32.r),
                            ),
                          ),
                          iconSize: 14.r,
                          onPressed: () {},
                          icon: Icon(Icons.arrow_outward_outlined),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
