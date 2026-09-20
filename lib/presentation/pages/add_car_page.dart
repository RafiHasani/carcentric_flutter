import 'dart:io';

import 'package:carcentric/core/app_providers/app_theme_data_provider.dart';
import 'package:carcentric/core/configs/appconfig.dart';
import 'package:carcentric/core/constants/app_colors.dart';
import 'package:carcentric/presentation/providers/car_provider.dart';
import 'package:carcentric/presentation/widgets/custom_appbar_widget.dart';
import 'package:carcentric/presentation/widgets/loader_widget.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';

class AddCarPage extends ConsumerStatefulWidget {
  static const String path = '/AddCarPage';
  const AddCarPage({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => AddCarPageState();
}

class AddCarPageState extends ConsumerState<AddCarPage> {
  @override
  Widget build(BuildContext context) {
    final theme = ref.read(appThemeDataProvider);
    final carProviderState = ref.watch(carProvider);

    final provider = ref.read(carProvider.notifier);

    return Scaffold(
      appBar: CustomAppBarWidget(
        title: 'Add Car',
        action: [],
        backButton: () {},
      ),
      body: LoaderWidget(
        isLoading:
            (carProviderState.apiCallStatus == .addingCar ||
            carProviderState.apiCallStatus == .addingImage ||
            carProviderState.apiCallStatus == .uploadingImages),
        child: SingleChildScrollView(
          child: Padding(
            padding: .all(8.h),
            child: Column(
              spacing: 8.h,
              children: [
                TextField(
                  maxLines: 1,
                  decoration: InputDecoration(hintText: 'Title'),
                ),
                TextField(
                  maxLines: 1,
                  decoration: InputDecoration(hintText: 'Brand'),
                ),
                TextField(
                  maxLines: 1,
                  decoration: InputDecoration(hintText: 'Model'),
                ),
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
                  items: Appconfig().provinceList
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
                TextField(
                  maxLines: 1,
                  decoration: InputDecoration(hintText: 'Address line 1'),
                ),
                TextField(
                  decoration: InputDecoration(
                    hintText: 'Address line 2 (Optional)',
                  ),
                ),

                SizedBox(
                  width: 0.9.sw,
                  child: DottedBorder(
                    options: RoundedRectDottedBorderOptions(
                      radius: Radius.circular(16.r),
                      dashPattern: [10, 8],
                      strokeWidth: 4,
                      padding: .all(4.r),
                      color: theme.colorScheme.onSecondaryFixedVariant,
                    ),

                    child: Center(
                      child: TextButton(
                        onPressed: () {
                          provider.pickCarImages();
                        },
                        child: Text('Add image'),
                      ),
                    ),
                  ),
                ),

                if (carProviderState.carImageList.isNotEmpty)
                  SizedBox(
                    height: 150.h,
                    child: ListView.builder(
                      scrollDirection: .horizontal,
                      itemCount: carProviderState.carImageList.length,
                      itemBuilder: (BuildContext context, int index) {
                        final image = carProviderState.carImageList.elementAt(
                          index,
                        );
                        return ImageCardViewWidget(image: image);
                      },
                    ),
                  ),

                20.verticalSpace,
              ],
            ),
          ),
        ),
      ),
      persistentFooterButtons: [
        SizedBox(
          width: 0.9.sw,
          child: ElevatedButton(onPressed: () {}, child: Text('Submit')),
        ),
      ],
    );
  }
}

class ImageCardViewWidget extends StatelessWidget {
  const ImageCardViewWidget({super.key, required this.image});

  final XFile image;

  @override
  Widget build(BuildContext context) {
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
        ],
      ),
    );
  }
}
