import 'package:carcentric/core/constants/app_colors.dart';
import 'package:carcentric/core/models/car_brand_model.dart';
import 'package:carcentric/core/utils/context_extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CategoryChipWidget extends StatelessWidget {
  final CarBrandModel brand;
  final bool isSelected;
  const CategoryChipWidget({
    super.key,
    required this.brand,
    this.isSelected = false,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: .symmetric(horizontal: 4.w),
      child: Chip(
        elevation: 9,
        backgroundColor: isSelected
            ? AppColors.focueButtonColorLight
            : AppColors.scaffoldBackgroundColor,
        label: Text(
          brand.name ?? '',
          style: isSelected
              ? context.textTheme.bodyMedium?.copyWith(color: Colors.black)
              : context.textTheme.bodyMedium?.copyWith(color: Colors.white),
        ),
        shape: RoundedRectangleBorder(
          side: BorderSide(color: AppColors.unFocuButtonColor, width: 0.5),
          borderRadius: .circular(56.r),
        ),
      ),
    );
  }
}
