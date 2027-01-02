import 'dart:io';

import 'package:carcentric/presentation/blocs/cubits/app_theme_cubit.dart';
import 'package:carcentric/presentation/blocs/cubits/car_cubit.dart';
import 'package:carcentric/presentation/blocs/states/car_state.dart';
import 'package:carcentric/presentation/widgets/circular_progress_widget.dart';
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

    return BlocBuilder<CarCubit, CarState>(
      builder: (context, carState) {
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
                  child:
                      (carState.apiCallStatus == .deletingCarImage &&
                          carState.deletingImageKey == imageKey)
                      ? Padding(
                          padding: .directional(top: 8.h, end: 8.w),
                          child: CircularProgressWidget(),
                        )
                      : Padding(
                          padding: .directional(top: 8.h, end: 8.w),
                          child: IconButton.filled(
                            padding: .zero,
                            iconSize: 12.r,
                            onPressed: () {
                              context.read<CarCubit>().removeSelectedImage(
                                imageKey,
                              );
                            },
                            icon: Icon(Icons.close),
                          ),
                        ),
                ),
              ),

              BlocSelector<CarCubit, CarState, double>(
                selector: (state) => state.imageProgress[imageKey] ?? 0.0,
                builder: (context, targetProgress) {
                  return TweenAnimationBuilder<double>(
                    tween: Tween<double>(end: targetProgress),
                    duration: const Duration(milliseconds: 300),
                    curve: Curves.linear,
                    builder: (context, animatedProgress, _) {
                      final percent = (animatedProgress * 100).round();
                      return Padding(
                        padding: EdgeInsets.only(
                          bottom: 16.h,
                        ).add(EdgeInsets.symmetric(horizontal: 8.w)),
                        child: Align(
                          alignment: Alignment.bottomCenter,
                          child: Row(
                            spacing: 8.w,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Expanded(
                                flex: 4,
                                child: LinearProgressIndicator(
                                  value:
                                      animatedProgress, // Must be 0.0 to 1.0, not 0 to 100
                                  backgroundColor: Colors.white,
                                  valueColor:
                                      const AlwaysStoppedAnimation<Color>(
                                        Colors.blueAccent,
                                      ),
                                  minHeight: 4.h,
                                  borderRadius: BorderRadius.circular(4.r),
                                ),
                              ),
                              Text(
                                '$percent%',
                                style: theme.textTheme.bodySmall,
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  );
                },
              ),

              if (!carState.imagesUploaded.contains(imageKey))
                Center(
                  child: IconButton.outlined(
                    onPressed: () {},
                    icon: Icon(Icons.cloud_upload_outlined),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}
