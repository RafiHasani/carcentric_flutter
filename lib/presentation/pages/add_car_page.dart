import 'dart:io';

import 'package:carcentric/core/app_providers/app_theme_data_provider.dart';
import 'package:carcentric/core/configs/appconfig.dart';
import 'package:carcentric/core/constants/app_colors.dart';
import 'package:carcentric/core/models/car_brand_model.dart';
import 'package:carcentric/presentation/providers/car_provider.dart';
import 'package:carcentric/presentation/providers/home_provider.dart';
import 'package:carcentric/presentation/widgets/custom_appbar_widget.dart';
import 'package:carcentric/presentation/widgets/loader_widget.dart';
import 'package:carcentric/presentation/widgets/svg_network_widget.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';
import 'package:material_ui/material_ui.dart';

class AddCarPage extends ConsumerStatefulWidget {
  static const String path = '/AddCarPage';

  const AddCarPage({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => AddCarPageState();
}

class AddCarPageState extends ConsumerState<AddCarPage> {
  final addCarFormKey = GlobalKey<FormState>();

  // Controllers
  final titleController = TextEditingController();
  final brandController = TextEditingController();
  final modelController = TextEditingController();
  final addressLine1Controller = TextEditingController();
  final addressLine2Controller = TextEditingController();

  String? selectedYear;
  String? selectedCity;
  CarBrandModel? selectedBrand;

  @override
  void dispose() {
    titleController.dispose();
    brandController.dispose();
    modelController.dispose();
    addressLine1Controller.dispose();
    addressLine2Controller.dispose();

    super.dispose();
  }

  String? requiredValidator(String? value, String fieldName) {
    if (value == null || value.trim().isEmpty) {
      return '$fieldName is required';
    }

    return null;
  }

  @override
  Widget build(BuildContext context) {
    final theme = ref.read(appThemeDataProvider);
    final carProviderState = ref.watch(carProvider);
    final carBrands = ref.watch(homePageProvider);

    final carProviderCaller = ref.read(carProvider.notifier);

    return PopScope(
      onPopInvokedWithResult: (didPop, result) {
        ref.read(carProvider.notifier);
      },
      child: Scaffold(
        appBar: CustomAppBarWidget(
          title: 'Add Car',
          action: [],
          backButton: () {},
        ),

        body: Form(
          key: addCarFormKey,
          child: LoaderWidget(
            isLoading:
                (carProviderState.apiCallStatus == .addingCar ||
                carProviderState.apiCallStatus == .addingImage ||
                carProviderState.apiCallStatus == .gettingUploadUrl),

            child: SingleChildScrollView(
              child: Padding(
                padding: .all(8.h),
                child: Column(
                  spacing: 8.h,
                  children: [
                    // Title
                    TextFormField(
                      controller: titleController,
                      maxLines: 1,
                      decoration: const InputDecoration(hintText: 'Title'),
                      validator: (value) {
                        return requiredValidator(value, 'Title');
                      },
                    ),

                    // Brand
                    DropdownButtonFormField<CarBrandModel>(
                      initialValue: selectedBrand,
                      hint: Text('Brand', style: TextStyle(fontSize: 10.sp)),
                      dropdownColor: AppColors.containerBackroundColor,

                      items: carBrands.carBrandsResponseModel?.data
                          ?.map(
                            (item) => DropdownMenuItem<CarBrandModel>(
                              value: item,
                              child: Row(
                                mainAxisAlignment: .spaceBetween,
                                children: [
                                  Text(
                                    item.name ?? '',
                                    style: theme.textTheme.bodyMedium,
                                  ),

                                  SizedBox(
                                    width: 32.h,
                                    height: 20.h,
                                    child: SvgNetworkWidget(
                                      image: Appconfig().getImageUrl(
                                        item.logoUrl ?? '',
                                      ),
                                      width: 20.h,
                                      height: 20.h,
                                      fit: .contain,
                                      errorWidgetSize: 20.h,
                                      imageColor: Colors.white,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          )
                          .toList(),

                      onChanged: (value) {
                        setState(() {
                          selectedBrand = value;
                        });
                      },

                      validator: (value) {
                        if (value == null) {
                          return 'Brand is required';
                        }

                        return null;
                      },
                    ),

                    // Model
                    TextFormField(
                      controller: modelController,
                      maxLines: 1,
                      decoration: const InputDecoration(hintText: 'Model'),
                      validator: (value) {
                        return requiredValidator(value, 'Model');
                      },
                    ),

                    // Year
                    DropdownButtonFormField<String>(
                      initialValue: selectedYear,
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

                      onChanged: (value) {
                        setState(() {
                          selectedYear = value;
                        });
                      },

                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Year is required';
                        }

                        return null;
                      },
                    ),

                    // City
                    DropdownButtonFormField<String>(
                      initialValue: selectedCity,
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

                      onChanged: (value) {
                        setState(() {
                          selectedCity = value;
                        });
                      },

                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'City is required';
                        }

                        return null;
                      },
                    ),

                    // Address Line 1
                    TextFormField(
                      controller: addressLine1Controller,
                      maxLines: 1,
                      decoration: const InputDecoration(
                        hintText: 'Address line 1',
                      ),
                      validator: (value) {
                        return requiredValidator(value, 'Address line 1');
                      },
                    ),

                    // Address Line 2 - Optional
                    TextFormField(
                      controller: addressLine2Controller,
                      maxLines: 1,
                      decoration: const InputDecoration(
                        hintText: 'Address line 2 (Optional)',
                      ),
                    ),

                    // Images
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
                              pickImageToUpload();
                            },
                            child: const Text('Add image'),
                          ),
                        ),
                      ),
                    ),

                    if (carProviderState.carImageList.isNotEmpty)
                      Column(
                        children: [
                          SizedBox(
                            height: 150.h,
                            child: LoaderWidget(
                              ifFailedCallback: () async {
                                final images = ref
                                    .read(carProvider)
                                    .carImageList;
                                if (images.isNotEmpty) {
                                  await carProviderCaller.gettingUploadUrls(
                                    images,
                                  );
                                }
                              },
                              ifFailed:
                                  carProviderState.apiCallStatus ==
                                  .gettingUploadUrlFailed,
                              isLoading:
                                  carProviderState.apiCallStatus ==
                                  .gettingUploadUrl,
                              child: ListView.builder(
                                scrollDirection: Axis.horizontal,
                                itemCount: carProviderState.carImageList.length,
                                itemBuilder: (context, index) {
                                  final image = carProviderState.carImageList
                                      .elementAt(index);

                                  final key = Appconfig().getImageKey(
                                    image.name,
                                  );

                                  return ImageCardViewWidget(
                                    key: ValueKey(key),
                                    image: image,
                                    imageKey: key,
                                  );
                                },
                              ),
                            ),
                          ),
                          SizedBox(
                            width: 1.sw,
                            child: ElevatedButton(
                              onPressed: () {
                                uploadImages();
                              },
                              child: const Text('Upload'),
                            ),
                          ),
                          20.verticalSpace,
                        ],
                      ),

                    20.verticalSpace,
                  ],
                ),
              ),
            ),
          ),
        ),

        persistentFooterButtons: [
          SizedBox(
            width: 1.sw,
            child: ElevatedButton(
              onPressed: () {
                final isValid = addCarFormKey.currentState?.validate() ?? false;

                if (!isValid) {
                  return;
                }

                // Form is valid here.
                debugPrint('Title: ${titleController.text}');
                debugPrint('Brand: ${brandController.text}');
                debugPrint('Model: ${modelController.text}');
                debugPrint('Year: $selectedYear');
                debugPrint('City: $selectedCity');
                debugPrint('Address 1: ${addressLine1Controller.text}');
                debugPrint('Address 2: ${addressLine2Controller.text}');
              },
              child: const Text('Submit'),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> pickImageToUpload() async {
    final provider = ref.read(carProvider.notifier);
    await provider.pickCarImages();
    final images = ref.read(carProvider).carImageList;
    if (images.isNotEmpty) {
      await provider.gettingUploadUrls(images);
    }
  }

  Future<void> uploadImages() async {
    final provider = ref.read(carProvider.notifier);
    await provider.uploadCarImages();
  }
}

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
    debugPrint('Image: $imageKey');
    debugPrint('Progress: ${state.imageProgress[imageKey]}');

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

          Align(
            alignment: .bottomCenter,
            child: Padding(
              padding: .only(bottom: 20.h),
              child: Row(
                spacing: 4.w,
                mainAxisSize: .min,
                children: [
                  Flexible(
                    child: Container(
                      width: 100.w,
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
                          value: state.imageProgress[imageKey] ?? 0.0,
                        ),
                      ),
                    ),
                  ),
                  Text(
                    '${state.imageProgress[imageKey] ?? 0} %',
                    style: theme.textTheme.bodySmall,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
