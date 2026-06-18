import 'package:carcentric/core/constants/app_colors.dart';
import 'package:carcentric/core/models/car_brand_model.dart';
import 'package:carcentric/core/utils/context_extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CategoryChipWidget extends StatelessWidget {
  final CarBrandModel brand;

  const CategoryChipWidget({super.key, required this.brand});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: .symmetric(horizontal: 2.w),
      child: Chip(
        backgroundColor: brand.isActive ?? false
            ? AppColors.containerBackroundColor
            : AppColors.containerBackroundColor,
        label: Text(brand.name ?? '', style: context.textTheme.bodyMedium),
        shape: RoundedRectangleBorder(borderRadius: .circular(56.r)),
      ),
    );
  }
}
