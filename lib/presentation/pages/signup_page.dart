import 'package:carcentric/core/app_providers/app_theme_data_provider.dart';
import 'package:carcentric/core/constants/app_colors.dart';
import 'package:carcentric/core/constants/enums.dart';
import 'package:carcentric/presentation/pages/home_page.dart';
import 'package:carcentric/presentation/providers/auth_provider.dart';
import 'package:carcentric/presentation/widgets/custom_appbar_widget.dart';
import 'package:carcentric/presentation/widgets/loader_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../core/extensions/context_extension.dart' show ContextExtension;

class SignupPage extends ConsumerStatefulWidget {
  static const String path = '/SignupPage';

  final TabController tabController;

  SignupPage({super.key, required this.tabController});
  final TextEditingController nameControler = .new();
  final TextEditingController usernameController = .new();
  final TextEditingController passwordController = .new();
  Role? roleSelected;

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _SignupPageState();
}

class _SignupPageState extends ConsumerState<SignupPage> {
  @override
  Widget build(BuildContext context) {
    final GlobalKey<FormState> signupFormKey = GlobalKey<FormState>();
    final theme = ref.read(appThemeDataProvider);

    final authProviderWatch = ref.watch(authProvider);

    ref.listen(authProvider, (pre, next) {
      if (next.authState == .registerSuccess) {
        navigateToHomePage(context);
      }

      if (next.authState == .registerFailed) {
        showSnack(context, next.errorMessage?.error ?? 'Something went wrong');
      }
    });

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
                  child: Text('Register', style: theme.textTheme.displaySmall),
                ),
              ),

              Expanded(
                child: LoaderWidget(
                  isLoading: authProviderWatch.authState == .registering,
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
                              controller: widget.nameControler,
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
                              controller: widget.usernameController,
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
                              controller: widget.passwordController,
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
                              initialValue: widget.roleSelected,
                              hint: Text(
                                'Role',
                                style: theme.textTheme.bodySmall,
                              ),
                              dropdownColor: AppColors.containerBackroundColor,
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
                                widget.roleSelected = value;
                              },
                            ),
                            16.verticalSpace,
                            ElevatedButton(
                              onPressed: () {
                                if (signupFormKey.currentState!.validate()) {
                                  ref
                                      .read(authProvider.notifier)
                                      .register(
                                        name: widget.nameControler.text.trim(),
                                        username: widget.usernameController.text
                                            .trim(),
                                        password: widget.passwordController.text
                                            .trim(),
                                        role: widget.roleSelected?.role ?? '',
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
  }

  navigateToHomePage(BuildContext context) {
    context.push(HomePage.path);
  }

  void showSnack(BuildContext context, String msg) {
    context.showMySnackBar(content: msg);
  }
}
