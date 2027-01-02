import 'package:carcentric/core/constants/app_colors.dart';
import 'package:carcentric/core/constants/enums.dart';
import 'package:carcentric/domain/models/car_dto.dart';
import 'package:carcentric/presentation/blocs/cubits/app_theme_cubit.dart';
import 'package:carcentric/presentation/blocs/cubits/car_cubit.dart';
import 'package:carcentric/presentation/blocs/states/app_theme_state.dart';
import 'package:carcentric/presentation/widgets/app_textfield_widget.dart';
import 'package:carcentric/presentation/widgets/car_feature_switch_widget.dart';
import 'package:carcentric/presentation/widgets/custom_appbar_widget.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class AddCarSpecsPage extends StatefulWidget {
  static const path = '/addcarspecspage';
  const AddCarSpecsPage({super.key, required this.dto});

  final CreateCarDto dto;

  @override
  State<AddCarSpecsPage> createState() => _AddCarSpecsPageState();
}

class _AddCarSpecsPageState extends State<AddCarSpecsPage> {
  final addCarSpecsFormKey = GlobalKey<FormState>();
  int? selectedDoors;
  final mileageController = TextEditingController();
  final numberOfDoorsController = TextEditingController();
  FuelType? selectedFuelType;
  Drivetrain? selectedDrivetrain;
  CarType? selectedType;

  List<CarFeature> selectedFeatures = [];
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AppThemeCubit, AppThemeDataState>(
      builder: (context, state) {
        final theme = state.themeData;
        return Scaffold(
          appBar: CustomAppBarWidget(
            title: 'Add Car Specs',
            action: [],
            backButton: () {
              final car = widget.dto.copyWith(
                carType: selectedType,
                drivetrain: selectedDrivetrain,
                fuelType: selectedFuelType,
                mileage: double.tryParse(mileageController.text.trim()),
                doors: int.tryParse(numberOfDoorsController.text.trim()),
                features: selectedFeatures,
              );

              context.pop(car);
            },
          ),
          body: SafeArea(
            child: Form(
              key: addCarSpecsFormKey,
              child: SingleChildScrollView(
                child: Padding(
                  padding: .all(8.h),
                  child: Column(
                    spacing: 8.h,
                    children: [
                      // Type
                      DropdownButtonFormField<CarType>(
                        initialValue: selectedType,
                        hint: Text('Type', style: theme.textTheme.bodyMedium),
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
                        onChanged: (v) => setState(() => selectedType = v),
                        validator: (v) =>
                            (v == null) ? 'Car type is required' : null,
                      ),
                      // Fuel Type
                      DropdownButtonFormField<FuelType>(
                        initialValue: selectedFuelType,
                        hint: Text(
                          'Fuel Type',
                          style: theme.textTheme.bodyMedium,
                        ),
                        dropdownColor: AppColors.containerBackroundColor,

                        items: FuelType.values
                            .map(
                              (item) => DropdownMenuItem<FuelType>(
                                value: item,
                                child: Text(
                                  item.title,
                                  style: theme.textTheme.bodyMedium,
                                ),
                              ),
                            )
                            .toList(),
                        onChanged: (v) => setState(() => selectedFuelType = v),
                        validator: (v) =>
                            (v == null) ? 'Car type is required' : null,
                      ),

                      // Derivation Type
                      DropdownButtonFormField<Drivetrain>(
                        initialValue: selectedDrivetrain,
                        hint: Text(
                          'Drivetrain Type',
                          style: theme.textTheme.bodyMedium,
                        ),
                        dropdownColor: AppColors.containerBackroundColor,

                        items: Drivetrain.values
                            .map(
                              (item) => DropdownMenuItem<Drivetrain>(
                                value: item,
                                child: Text(
                                  item.title,
                                  style: theme.textTheme.bodyMedium,
                                ),
                              ),
                            )
                            .toList(),
                        onChanged: (v) =>
                            setState(() => selectedDrivetrain = v),
                        validator: (v) =>
                            (v == null) ? 'Car type is required' : null,
                      ),

                      // Mileage
                      AppTextFormField(
                        controller: mileageController,
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                        style: theme.textTheme.bodyMedium,
                        maxLength: 6,
                        decoration: const InputDecoration(
                          hintText: 'Mileage',
                          counterText: '',
                        ),
                        validator: (v) => requiredValidator(v, 'Mileage'),
                      ),

                      // number of doors
                      AppTextFormField(
                        controller: numberOfDoorsController,
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                        style: theme.textTheme.bodyMedium,
                        maxLength: 2,
                        decoration: const InputDecoration(
                          hintText: 'Number of doors',
                          counterText: '',
                        ),
                        validator: (v) =>
                            requiredValidator(v, 'Number of doors'),
                      ),

                      16.verticalSpace,
                      // car Featrues switch list
                      Row(
                        children: [
                          Text(
                            'Other Features',
                            style: theme.textTheme.titleLarge,
                          ),
                        ],
                      ),
                      CarFeatureSwitchWidget(
                        callback: (List<CarFeature> features) {
                          selectedFeatures = features;
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  String? requiredValidator(String? value, String fieldName) {
    if (value == null || value.trim().isEmpty) {
      return '$fieldName is required';
    }
    return null;
  }
}
