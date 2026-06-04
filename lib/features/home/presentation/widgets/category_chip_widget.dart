import 'package:carcentric/core/constants/app_colors.dart';
import 'package:carcentric/core/utils/context_extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CategoryChipWidget extends StatelessWidget {
  final bool isSelected;
  final String title;

  const CategoryChipWidget({
    super.key,
    required this.title,
    this.isSelected = false,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: .symmetric(horizontal: 2.w),
      child: Chip(
        backgroundColor: isSelected
            ? AppColors.containerBackroundColor
            : AppColors.containerBackroundColor,
        label: Text(title, style: context.textTheme.bodyMedium),
        shape: RoundedRectangleBorder(borderRadius: .circular(56.r)),
      ),
    );
  }
}
