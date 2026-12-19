import 'dart:io';

import 'package:carcentric/presentation/blocs/cubits/app_theme_cubit.dart';
import 'package:carcentric/presentation/blocs/cubits/car_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';
import 'package:material_ui/material_ui.dart';

class ImageCardViewWidget extends StatelessWidget {
  const ImageCardViewWidget({
    super.key,
    required this.image,
    required this.imageKey,
  });

  final XFile image;
  final String imageKey;

  @override
  Widget build(BuildContext context) {
    final theme = context.watch<AppThemeCubit>().state.themeData;

    // Only this widget rebuilds when this specific file's progress changes.
    final progress = context.select<CarCubit, double>(
      (cubit) => cubit.state.imageProgress[imageKey] ?? 0.0,
    );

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
          Align(
            alignment: Alignment.bottomCenter,
            child: Padding(
              padding: EdgeInsets.only(bottom: 20.h),
              child: Row(
                spacing: 4.w,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text('${progress}%', style: theme.textTheme.bodySmall),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
