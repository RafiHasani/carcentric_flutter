import 'package:carcentric/core/configs/appconfig.dart';
import 'package:carcentric/core/constants/app_colors.dart';
import 'package:carcentric/core/models/car_brand_model.dart';
import 'package:carcentric/presentation/blocs/cubits/app_theme_cubit.dart';
import 'package:carcentric/presentation/blocs/cubits/car_cubit.dart';
import 'package:carcentric/presentation/blocs/cubits/home_page_cubit.dart';
import 'package:carcentric/presentation/blocs/states/app_theme_state.dart';
import 'package:carcentric/presentation/blocs/states/car_state.dart';
import 'package:carcentric/presentation/blocs/states/home_page_state.dart';
import 'package:carcentric/presentation/widgets/custom_appbar_widget.dart';
import 'package:carcentric/presentation/widgets/image_upload_card_widget.dart';
import 'package:carcentric/presentation/widgets/loader_widget.dart';
import 'package:carcentric/presentation/widgets/svg_network_widget.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';
import 'package:material_ui/material_ui.dart';

class AddCarPage extends StatefulWidget {
  static const String path = '/AddCarPage';

  const AddCarPage({super.key});

  @override
  State<AddCarPage> createState() => AddCarPageState();
}

class AddCarPageState extends State<AddCarPage> {
  final addCarFormKey = GlobalKey<FormState>();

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
    // Theme: only this widget's builder rebuilds on theme change.
    return BlocBuilder<AppThemeCubit, AppThemeDataState>(
      builder: (context, themeState) {
        final theme = themeState.themeData;

        return PopScope(
          onPopInvokedWithResult: (didPop, result) {
            // no-op
          },
          child: Scaffold(
            appBar: CustomAppBarWidget(
              title: 'Add Car',
              action: [],
              backButton: () {},
            ),
            body: Form(
              key: addCarFormKey,
              child: BlocConsumer<CarCubit, CarState>(
                // Side effects: show SnackBar on failure, etc.
                listener: (context, carState) {
                  if (carState.apiCallStatus ==
                          CarApiState.uploadingImagesFailed &&
                      carState.errorMessage != null) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text(carState.errorMessage!.error)),
                    );
                  }
                },
                builder: (context, carState) {
                  return LoaderWidget(
                    isLoading:
                        (carState.apiCallStatus == CarApiState.addingCar ||
                        carState.apiCallStatus == CarApiState.addingImage ||
                        carState.apiCallStatus == CarApiState.gettingUploadUrl),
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
                              decoration: const InputDecoration(
                                hintText: 'Title',
                              ),
                              validator: (v) => requiredValidator(v, 'Title'),
                            ),

                            // Brand dropdown — only this rebuilds when brands change.
                            BlocBuilder<HomePageCubit, HomePageState>(
                              builder: (context, homeState) {
                                return DropdownButtonFormField<CarBrandModel>(
                                  initialValue: selectedBrand,
                                  hint: Text(
                                    'Brand',
                                    style: TextStyle(fontSize: 10.sp),
                                  ),
                                  dropdownColor:
                                      AppColors.containerBackroundColor,
                                  items: homeState.carBrandsResponseModel?.data
                                      ?.map(
                                        (
                                          item,
                                        ) => DropdownMenuItem<CarBrandModel>(
                                          value: item,
                                          child: Row(
                                            mainAxisAlignment: .spaceBetween,
                                            children: [
                                              Text(
                                                item.name ?? '',
                                                style:
                                                    theme.textTheme.bodyMedium,
                                              ),
                                              SizedBox(
                                                width: 32.h,
                                                height: 20.h,
                                                child: SvgNetworkWidget(
                                                  image: Appconfig()
                                                      .getImageUrl(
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
                                  onChanged: (value) =>
                                      setState(() => selectedBrand = value),
                                  validator: (value) => value == null
                                      ? 'Brand is required'
                                      : null,
                                );
                              },
                            ),

                            // Model
                            TextFormField(
                              controller: modelController,
                              maxLines: 1,
                              decoration: const InputDecoration(
                                hintText: 'Model',
                              ),
                              validator: (v) => requiredValidator(v, 'Model'),
                            ),

                            // Year
                            DropdownButtonFormField<String>(
                              initialValue: selectedYear,
                              hint: Text(
                                'Year',
                                style: TextStyle(fontSize: 10.sp),
                              ),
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
                              onChanged: (v) =>
                                  setState(() => selectedYear = v),
                              validator: (v) => (v == null || v.isEmpty)
                                  ? 'Year is required'
                                  : null,
                            ),

                            // City
                            DropdownButtonFormField<String>(
                              initialValue: selectedCity,
                              hint: Text(
                                'City',
                                style: TextStyle(fontSize: 10.sp),
                              ),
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
                              onChanged: (v) =>
                                  setState(() => selectedCity = v),
                              validator: (v) => (v == null || v.isEmpty)
                                  ? 'City is required'
                                  : null,
                            ),

                            // Address 1
                            TextFormField(
                              controller: addressLine1Controller,
                              maxLines: 1,
                              decoration: const InputDecoration(
                                hintText: 'Address line 1',
                              ),
                              validator: (v) =>
                                  requiredValidator(v, 'Address line 1'),
                            ),

                            // Address 2
                            TextFormField(
                              controller: addressLine2Controller,
                              maxLines: 1,
                              decoration: const InputDecoration(
                                hintText: 'Address line 2 (Optional)',
                              ),
                            ),

                            // Add image button
                            SizedBox(
                              width: 0.9.sw,
                              child: DottedBorder(
                                options: RoundedRectDottedBorderOptions(
                                  radius: Radius.circular(16.r),
                                  dashPattern: [10, 8],
                                  strokeWidth: 4,
                                  padding: .all(4.r),
                                  color:
                                      theme.colorScheme.onSecondaryFixedVariant,
                                ),
                                child: Center(
                                  child: TextButton(
                                    onPressed: pickImageToUpload,
                                    child: const Text('Add image'),
                                  ),
                                ),
                              ),
                            ),

                            // Image list — only rebuilds when carImageList or upload status changes
                            if (carState.carImageList.isNotEmpty)
                              Column(
                                children: [
                                  SizedBox(
                                    height: 150.h,
                                    child: LoaderWidget(
                                      ifFailedCallback: () async {
                                        final images = context
                                            .read<CarCubit>()
                                            .state
                                            .carImageList;
                                        if (images.isNotEmpty) {
                                          await context
                                              .read<CarCubit>()
                                              .gettingUploadUrls(images);
                                        }
                                      },
                                      ifFailed:
                                          carState.apiCallStatus ==
                                          CarApiState.gettingUploadUrlFailed,
                                      isLoading:
                                          carState.apiCallStatus ==
                                          CarApiState.gettingUploadUrl,
                                      child: ListView.builder(
                                        scrollDirection: Axis.horizontal,
                                        itemCount: carState.carImageList.length,
                                        itemBuilder: (context, index) {
                                          final image = carState.carImageList
                                              .elementAt(index);
                                          final key = image.fileKey;
                                          return ImageCardViewWidget(
                                            key: ValueKey(key),
                                            image: image.file ?? XFile(''),
                                            imageKey: key,
                                          );
                                        },
                                      ),
                                    ),
                                  ),
                                  SizedBox(
                                    width: 1.sw,
                                    child: ElevatedButton(
                                      onPressed: uploadImages,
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
                  );
                },
              ),
            ),
            persistentFooterButtons: [
              SizedBox(
                width: 1.sw,
                child: ElevatedButton(
                  onPressed: () {
                    final isValid =
                        addCarFormKey.currentState?.validate() ?? false;
                    if (!isValid) return;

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
      },
    );
  }

  Future<void> pickImageToUpload() async {
    final cubit = context.read<CarCubit>();
    await cubit.pickCarImages();
    final images = cubit.state.carImageList;
    if (images.isNotEmpty) {
      await cubit.gettingUploadUrls(images);
    }
  }

  Future<void> uploadImages() async {
    await context.read<CarCubit>().uploadCarImages();
  }
}
