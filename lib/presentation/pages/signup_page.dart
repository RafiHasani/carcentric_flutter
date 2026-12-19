import 'package:carcentric/core/constants/app_colors.dart';
import 'package:carcentric/core/constants/enums.dart';
import 'package:carcentric/presentation/blocs/cubits/app_theme_cubit.dart';
import 'package:carcentric/presentation/blocs/cubits/auth_cubit.dart';
import 'package:carcentric/presentation/blocs/states/auth_state.dart';
import 'package:carcentric/presentation/pages/home_page.dart';
import 'package:carcentric/presentation/widgets/loader_widget.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/extensions/context_extension.dart' show ContextExtension;

class SignupPage extends StatefulWidget {
  static const String path = '/SignupPage';

  final TabController tabController;

  const SignupPage({super.key, required this.tabController});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  final TextEditingController nameControler = TextEditingController();
  final TextEditingController usernameController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  Role? roleSelected;

  final GlobalKey<FormState> signupFormKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    final theme = context.watch<AppThemeCubit>().state.themeData;

    return BlocConsumer<AuthCubit, AuthProviderState>(
      listener: (context, authState) {
        if (authState.authState == AuthState.registerSuccess) {
          navigateToHomePage(context);
        }
        if (authState.authState == AuthState.registerFailed) {
          showSnack(
            context,
            authState.errorMessage?.error ?? 'Something went wrong',
          );
        }
      },
      builder: (context, authState) {
        return Scaffold(
          body: Align(
            alignment: .bottomEnd,
            child: Card(
              color: AppColors.containerBackroundColor,
              child: Column(
                mainAxisAlignment: .end,
                mainAxisSize: .min,
                children: [
                  Align(
                    alignment: .topStart,
                    child: TextButton.icon(
                      icon: Icon(Icons.arrow_back_ios_rounded),
                      style: ElevatedButton.styleFrom(
                        foregroundColor: AppColors.whiteColor,
                      ),
                      onPressed: () {
                        widget.tabController.animateTo(0);
                      },
                      label: Text('Back'),
                    ),
                  ),
                  Center(
                    child: Padding(
                      padding: EdgeInsets.all(16.h),
                      child: Text(
                        'Register',
                        style: theme.textTheme.displaySmall,
                      ),
                    ),
                  ),
                  Expanded(
                    child: LoaderWidget(
                      isLoading: authState.authState == AuthState.registering,
                      child: Form(
                        key: signupFormKey,
                        child: SingleChildScrollView(
                          child: Padding(
                            padding: .all(8.r),
                            child: Column(
                              mainAxisAlignment: .end,
                              mainAxisSize: .min,
                              spacing: 8.h,
                              children: [
                                TextFormField(
                                  controller: nameControler,
                                  decoration: const InputDecoration(
                                    hintText: 'Name',
                                  ),
                                  validator: (value) {
                                    if (value == null || value.trim().isEmpty) {
                                      return 'Please enter your name';
                                    }
                                    return null;
                                  },
                                ),
                                TextFormField(
                                  inputFormatters: [
                                    TextInputFormatter.withFunction(
                                      (oldValue, newValue) => newValue.copyWith(
                                        text: newValue.text.toLowerCase(),
                                      ),
                                    ),
                                  ],
                                  controller: usernameController,
                                  decoration: const InputDecoration(
                                    hintText: 'Username',
                                  ),
                                  validator: (value) {
                                    if (value == null || value.trim().isEmpty) {
                                      return 'Please enter a username';
                                    }
                                    return null;
                                  },
                                ),
                                TextFormField(
                                  controller: passwordController,
                                  decoration: const InputDecoration(
                                    hintText: 'Password',
                                  ),
                                  obscureText: true,
                                  validator: (value) {
                                    if (value == null || value.length < 6) {
                                      return 'Password must be at least 6 characters';
                                    }
                                    return null;
                                  },
                                ),
                                DropdownButtonFormField<Role>(
                                  initialValue: roleSelected,
                                  hint: Text(
                                    'Role',
                                    style: theme.textTheme.bodySmall,
                                  ),
                                  dropdownColor:
                                      AppColors.containerBackroundColor,
                                  items: Role.values
                                      .map(
                                        (item) => DropdownMenuItem<Role>(
                                          value: item,
                                          child: Text(
                                            item.role,
                                            style: theme.textTheme.bodySmall
                                                ?.copyWith(
                                                  color: AppColors.whiteColor,
                                                ),
                                          ),
                                        ),
                                      )
                                      .toList(),
                                  validator: (value) {
                                    if (value == null) {
                                      return 'Please select a role';
                                    }
                                    return null;
                                  },
                                  onChanged: (value) {
                                    setState(() {
                                      roleSelected = value;
                                    });
                                  },
                                ),
                                16.verticalSpace,
                                ElevatedButton(
                                  onPressed: () {
                                    if (signupFormKey.currentState!
                                        .validate()) {
                                      context.read<AuthCubit>().register(
                                        name: nameControler.text.trim(),
                                        username: usernameController.text
                                            .trim(),
                                        password: passwordController.text
                                            .trim(),
                                        role: roleSelected?.role ?? '',
                                      );
                                    }
                                  },
                                  style: ElevatedButton.styleFrom(
                                    minimumSize: Size(double.infinity, 42.h),
                                  ),
                                  child: const Text('Signup'),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  void navigateToHomePage(BuildContext context) {
    context.push(HomePage.path);
  }

  void showSnack(BuildContext context, String msg) {
    context.showMySnackBar(content: msg);
  }
}
