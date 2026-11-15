import 'package:carcentric/core/configs/appconfig.dart';
import 'package:carcentric/core/constants/app_colors.dart';
import 'package:carcentric/core/models/car_brand_model.dart';
import 'package:carcentric/core/utils/context_extension.dart';
import 'package:carcentric/presentation/widgets/svg_network_widget.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class BrandsChipWidget extends StatelessWidget {
  final CarBrandModel brand;
  final bool isSelected;
  const BrandsChipWidget({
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
            : AppColors.containerBackroundColor,
        label: Row(
          spacing: 4.w,
          children: [
            Text(
              brand.name ?? '',
              style: isSelected
                  ? context.textTheme.bodyMedium?.copyWith(color: Colors.black)
                  : context.textTheme.bodyMedium?.copyWith(color: Colors.white),
            ),
            SizedBox(
              width: 32.h,
              height: 20.h,
              child: SvgNetworkWidget(
                image: Appconfig().getImageUrl(brand.logoUrl ?? ''),
                width: 20.h,
                height: 20.h,
                fit: .contain,
                errorWidgetSize: 20.h,
                imageColor: Colors.white,
              ),
            ),
          ],
        ),
        shape: RoundedRectangleBorder(
          side: BorderSide(color: AppColors.unFocuButtonColor, width: 0.5),
          borderRadius: .circular(56.r),
        ),
      ),
    );
  }
}
