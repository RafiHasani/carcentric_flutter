import 'dart:io';

import 'package:carcentric/core/app_providers/app_theme_data_provider.dart';
import 'package:carcentric/presentation/providers/car_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';
import 'package:material_ui/material_ui.dart';

class ImageCardViewWidget extends ConsumerWidget {
  const ImageCardViewWidget({
    super.key,
    required this.image,
    required this.imageKey,
  });

  final XFile image;
  final String imageKey;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(carProvider);
    final provider = ref.read(carProvider.notifier);

    final theme = ref.read(appThemeDataProvider);

    return SizedBox(
      height: 140.h,
      width: 120.w,
      child: Stack(
        children: [
          SizedBox(
            height: 140.h,
            width: 120.w,
            child: Card(
              clipBehavior: .antiAliasWithSaveLayer,
              child: Image.file(File(image.path), fit: .cover),
            ),
          ),
          Align(
            alignment: .topEnd,
            child: SizedBox(
              height: 20.h,
              width: 20.w,
              child: Padding(
                padding: .directional(top: 8.h, end: 8.w),
                child: IconButton.filled(
                  padding: .zero,
                  iconSize: 12.r,
                  onPressed: () {},
                  icon: Icon(Icons.close),
                ),
              ),
            ),
          ),

          ValueListenableBuilder<double>(
            valueListenable: provider.progressIndicatorMap,
            builder: (context, value, child) {
              print('BUILDER EXECUTED: $value');

              final progress = value;
              print(progress);
              return Align(
                alignment: .bottomCenter,
                child: Padding(
                  padding: .only(bottom: 20.h),
                  child: Row(
                    spacing: 4.w,
                    mainAxisAlignment: .spaceBetween,
                    mainAxisSize: .min,
                    children: [
                      Flexible(
                        child: Container(
                          width: 70.w,
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.white, width: 1),
                            borderRadius: BorderRadius.circular(8.r),
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(8.r),
                            child: LinearProgressIndicator(
                              minHeight: 8.h,
                              backgroundColor: Colors.transparent,
                              color: Colors.blue,
                              value: value ?? 0.0,
                            ),
                          ),
                        ),
                      ),
                      // ignore: unnecessary_brace_in_string_interps
                      Text('${value}%', style: theme.textTheme.bodySmall),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
