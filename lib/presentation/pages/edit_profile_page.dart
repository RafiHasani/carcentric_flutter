import 'package:cached_network_image/cached_network_image.dart';
import 'package:carcentric/core/configs/appconfig.dart';
import 'package:carcentric/core/constants/app_colors.dart';
import 'package:carcentric/core/extensions/context_extension.dart';
import 'package:carcentric/core/models/address_model.dart';
import 'package:carcentric/presentation/blocs/cubits/app_theme_cubit.dart';
import 'package:carcentric/presentation/blocs/cubits/auth_cubit.dart';
import 'package:carcentric/presentation/blocs/states/auth_state.dart';
import 'package:carcentric/presentation/pages/home_page.dart';
import 'package:carcentric/presentation/widgets/custom_appbar_widget.dart';
import 'package:carcentric/presentation/widgets/hide_keyboard_widget.dart';
import 'package:carcentric/presentation/widgets/loader_widget.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class EditProfilePage extends StatefulWidget {
  static const String path = '/EditProfilePage';

  const EditProfilePage({super.key});

  @override
  State<EditProfilePage> createState() => _EditProfilePageState();
}

class _EditProfilePageState extends State<EditProfilePage> {
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  final TextEditingController nameController = TextEditingController();
  final TextEditingController photoController = TextEditingController();
  final TextEditingController address1Controller = TextEditingController();
  final TextEditingController address2Controller = TextEditingController();

  String? selectedCity;

  @override
  void initState() {
    super.initState();

    final authState = context.read<AuthCubit>().state;
    final user = authState.user;

    nameController.text = user?.name ?? '';
    photoController.text = user?.phone ?? '';
    selectedCity = user?.address?.city;

    final addresses = user?.address;
    if (addresses != null) {
      address1Controller.text = addresses.addressLine1 ?? '';
    }
    if (addresses != null) {
      address2Controller.text = addresses.addressLine2 ?? '';
    }
  }

  @override
  void dispose() {
    nameController.dispose();
    photoController.dispose();
    address1Controller.dispose();
    address2Controller.dispose();
    super.dispose();
  }

  String? validateName(String? value) {
    final text = value?.trim() ?? '';
    if (text.isEmpty) return null;
    if (text.length < 2) return 'Name must be at least 2 characters';
    if (text.length > 50) return 'Name cannot exceed 50 characters';
    return null;
  }

  String? validatePhone(String? value) {
    final text = value?.trim() ?? '';
    if (text.isEmpty) return null;
    final phoneRegex = RegExp(r'^\+?[0-9]{9,15}$');
    if (!phoneRegex.hasMatch(text)) {
      return 'Please enter a valid phone number';
    }
    return null;
  }

  String? validateAddress(String? value) {
    final text = value?.trim() ?? '';
    if (text.isEmpty) return null;
    if (text.length < 3) return 'Address must be at least 3 characters';
    if (text.length > 150) return 'Address cannot exceed 150 characters';
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final theme = context.watch<AppThemeCubit>().state.themeData;

    return BlocConsumer<AuthCubit, AuthProviderState>(
      listener: (context, authState) async {
        if (authState.authState == AuthState.uploadingProfilePhotoFailed) {
          context.showMySnackBar(
            content:
                authState.errorMessage?.error ??
                'Updating profile photo failed',
          );
        } else if (authState.authState == AuthState.updatingFailed) {
          context.showMySnackBar(
            content: authState.errorMessage?.error ?? 'Updating profile failed',
          );
        } else if (authState.authState ==
            AuthState.uploadingProfilePhotoSuccess) {
          await context.showMySnackBar(content: 'Update profile successfully');
          if (mounted) gotoHome();
        } else if (authState.authState == AuthState.updatingSuccess) {
          await context.showMySnackBar(content: 'Update profile successfully');
          if (mounted) gotoHome();
        }
      },
      builder: (context, authState) {
        return Scaffold(
          appBar: CustomAppBarWidget(
            title: 'Edit Profile',
            action: [],
            backButton: () {},
          ),
          body: HideKeyboardWidget(
            child: LoaderWidget(
              isLoading: authState.authState == AuthState.updatingProfile,
              child: Padding(
                padding: .all(8.r),
                child: Form(
                  key: formKey,
                  child: Column(
                    spacing: 8.h,
                    children: [
                      24.verticalSpace,
                      Center(
                        child: Container(
                          height: 100.h,
                          width: 100.w,
                          alignment: .topCenter,
                          child: Stack(
                            clipBehavior: .hardEdge,
                            children: [
                              if (authState.updateProfileImage == null)
                                Center(
                                  child: CircleAvatar(
                                    radius: 42.r,
                                    backgroundImage: CachedNetworkImageProvider(
                                      Appconfig().user?.avatar ?? '',
                                    ),
                                  ),
                                ),
                              if (authState.updateProfileImage != null)
                                Center(
                                  child: CircleAvatar(
                                    radius: 42.r,
                                    backgroundImage: Image.file(
                                      authState.updateProfileImage!,
                                      fit: .contain,
                                    ).image,
                                  ),
                                ),
                              Align(
                                alignment: .bottomCenter,
                                child: InkWell(
                                  onTap: () {
                                    context
                                        .read<AuthCubit>()
                                        .updateProfilePhoto();
                                  },
                                  child: Container(
                                    padding: .symmetric(horizontal: 18.w),
                                    margin: .only(bottom: 8.h),
                                    decoration: BoxDecoration(
                                      color: theme.colorScheme.onSurfaceVariant,
                                      borderRadius: .only(
                                        bottomLeft: .circular(16.r),
                                        bottomRight: .circular(16.r),
                                      ),
                                    ),
                                    child: Text(
                                      'Edit',
                                      style: theme.textTheme.bodyMedium
                                          ?.copyWith(
                                            color: theme
                                                .colorScheme
                                                .onSecondaryFixed,
                                          ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),

                      TextFormField(
                        controller: nameController,
                        decoration: const InputDecoration(hintText: 'Name'),
                        validator: validateName,
                      ),

                      TextFormField(
                        controller: photoController,
                        keyboardType: TextInputType.phone,
                        decoration: const InputDecoration(hintText: 'Phone'),
                        validator: validatePhone,
                      ),

                      DropdownButtonFormField<String>(
                        style: theme.textTheme.bodyLarge,
                        initialValue: selectedCity,
                        hint: Text('City', style: TextStyle(fontSize: 10.sp)),
                        dropdownColor: AppColors.containerBackroundColor,
                        items: Appconfig().provinceList
                            .map(
                              (item) => DropdownMenuItem<String>(
                                value: item.toString(),
                                child: Text(
                                  item.toString(),
                                  style: theme.textTheme.bodyLarge,
                                ),
                              ),
                            )
                            .toList(),
                        onChanged: (value) {
                          setState(() {
                            selectedCity = value;
                          });
                        },
                      ),

                      TextFormField(
                        controller: address1Controller,
                        decoration: const InputDecoration(
                          hintText: 'Address 1',
                        ),
                        validator: validateAddress,
                      ),

                      TextFormField(
                        controller: address2Controller,
                        decoration: const InputDecoration(
                          hintText: 'Address 2',
                        ),
                        validator: validateAddress,
                      ),

                      8.verticalSpace,

                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          minimumSize: Size(double.infinity, 42.h),
                        ),
                        onPressed: () {
                          final isValid = formKey.currentState!.validate();
                          if (!isValid) return;

                          final address = Address(
                            addressLine1: address1Controller.text.trim(),
                            addressLine2: address2Controller.text.trim(),
                            city: selectedCity,
                          );

                          context.read<AuthCubit>().updateProfile({
                            "name": nameController.text.trim(),
                            "phone": photoController.text.trim(),
                            "address": address.toJson(),
                          });
                        },
                        child: const Text('Update'),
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

  void gotoHome() {
    context.go(HomePage.path);
  }
}
