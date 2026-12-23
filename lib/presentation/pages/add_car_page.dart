import 'package:carcentric/core/configs/appconfig.dart';
import 'package:carcentric/core/constants/app_colors.dart';
import 'package:carcentric/core/constants/enums.dart';
import 'package:carcentric/core/extensions/context_extension.dart';
import 'package:carcentric/core/models/address_model.dart';
import 'package:carcentric/core/models/car_brand_model.dart';
import 'package:carcentric/domain/models/car_dto.dart';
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
import 'package:go_router/go_router.dart';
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
  CarType? selectedType;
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
  void initState() {
    super.initState();
    context.read<HomePageCubit>().getCarBrands();
  }

  @override
  Widget build(BuildContext context) {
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
                listener: (context, carState) {
                  if (carState.apiCallStatus ==
                          CarApiState.uploadingImagesFailed &&
                      carState.errorMessage != null) {
                    context.showMySnackBar(
                      content: carState.errorMessage!.error,
                    );
                  } else if (carState.apiCallStatus == .addingCarSuccess) {
                    context.showMySnackBar(content: 'Adding car successful');
                    context.pop();
                  } else if (carState.apiCallStatus == .addingCarFailed) {
                    context.showMySnackBar(content: 'Adding car failed');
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
                                  style: theme.textTheme.bodyMedium,

                                  initialValue: selectedBrand,
                                  hint: Text(
                                    'Brand',
                                    style: theme.textTheme.bodySmall,
                                  ),
                                  dropdownColor:
                                      AppColors.containerBackroundColor,
                                  items: homeState.carBrandsList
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
                                              16.horizontalSpace,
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
                              style: theme.textTheme.bodyMedium,
                              decoration: const InputDecoration(
                                hintText: 'Model',
                              ),
                              validator: (v) => requiredValidator(v, 'Model'),
                            ),
                            // Type
                            DropdownButtonFormField<CarType>(
                              initialValue: selectedType,
                              hint: Text(
                                'Type',
                                style: theme.textTheme.bodyMedium,
                              ),
                              dropdownColor: AppColors.containerBackroundColor,

                              items: CarType.values
                                  .map(
                                    (item) => DropdownMenuItem<CarType>(
                                      value: item,
                                      child: Text(
                                        item.label,
                                        style: theme.textTheme.bodyMedium,
                                      ),
                                    ),
                                  )
                                  .toList(),
                              onChanged: (v) =>
                                  setState(() => selectedType = v),
                              validator: (v) =>
                                  (v == null) ? 'Car type is required' : null,
                            ),

                            // Year
                            DropdownButtonFormField<String>(
                              initialValue: selectedYear,
                              hint: Text(
                                'Year',
                                style: theme.textTheme.bodyMedium,
                              ),
                              dropdownColor: AppColors.containerBackroundColor,

                              items: Appconfig().carModelYears.reversed
                                  .map(
                                    (item) => DropdownMenuItem<String>(
                                      value: item.toString(),
                                      child: Text(
                                        item.toString(),
                                        style: theme.textTheme.bodyMedium,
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
                                style: theme.textTheme.bodyMedium,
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

                    final carDto = CreateCarDto(
                      title: titleController.text.trim(),
                      brand: selectedBrand?.name ?? '',
                      model: modelController.text.trim(),
                      year: int.parse('${selectedYear ?? DateTime.now().year}'),
                      carType: selectedType ?? CarType.commercial,
                      pricePerDay: 45.0,
                      address: Address(
                        addressLine1: addressLine1Controller.text.trim(),
                        addressLine2: addressLine2Controller.text.trim(),
                        city: selectedCity,
                        coordinate: AddressCoordinate(
                          lat: 34.5553,
                          lng: 69.2075,
                        ),
                      ),
                      isAvailable: true,
                      images: [],
                    );

                    context.read<CarCubit>().addCar(carDto);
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
