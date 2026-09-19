import 'package:carcentric/core/app_providers/app_theme_data_provider.dart';
import 'package:carcentric/core/configs/appconfig.dart';
import 'package:carcentric/core/constants/app_colors.dart';
import 'package:carcentric/presentation/widgets/custom_appbar_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AddCarPage extends ConsumerWidget {
  static const String path = '/AddCarPage';
  const AddCarPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = ref.read(appThemeDataProvider);

    return Scaffold(
      appBar: CustomAppBarWidget(
        title: 'Add Car',
        action: [],
        backButton: () {},
      ),
      body: Padding(
        padding: .all(8.h),
        child: Column(
          spacing: 8,
          children: [
            TextField(decoration: InputDecoration(hintText: 'Title')),
            TextField(decoration: InputDecoration(hintText: 'Brand')),
            TextField(decoration: InputDecoration(hintText: 'Model')),
            DropdownButtonFormField<String>(
              hint: Text('Year', style: TextStyle(fontSize: 10.sp)),
              dropdownColor: AppColors.containerBackroundColor,
              items: Appconfig().carModelYears
                  .map(
                    (item) => DropdownMenuItem<String>(
                      value: item.toString(),
                      child: Text(
                        item.toString(),
                        style: theme.textTheme.bodySmall,
                      ),
                    ),
                  )
                  .toList(),
              onChanged: (value) {},
            ),

            DropdownButtonFormField<String>(
              hint: Text('City', style: TextStyle(fontSize: 10.sp)),
              dropdownColor: AppColors.containerBackroundColor,
              items: Appconfig().carModelYears
                  .map(
                    (item) => DropdownMenuItem<String>(
                      value: item.toString(),
                      child: Text(
                        item.toString(),
                        style: theme.textTheme.bodySmall,
                      ),
                    ),
                  )
                  .toList(),
              onChanged: (value) {},
            ),
            TextField(decoration: InputDecoration(hintText: 'Address line 1')),
            TextField(
              decoration: InputDecoration(
                hintText: 'Address line 2 (Optional)',
              ),
            ),
          ],
        ),
      ),
    );
  }
}
