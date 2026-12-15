import 'package:carcentric/core/app_providers/app_theme_data_provider.dart';
import 'package:carcentric/core/constants/app_colors.dart';
import 'package:carcentric/core/extensions/context_extension.dart';
import 'package:carcentric/presentation/pages/home_page.dart';
import 'package:carcentric/presentation/pages/signup_page.dart';
import 'package:carcentric/presentation/providers/auth_provider.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class LoginPage extends ConsumerStatefulWidget {
  static const String path = '/login';
  const LoginPage({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _LoginPageState();
}

class _LoginPageState extends ConsumerState<LoginPage>
    with SingleTickerProviderStateMixin {
  late TabController tabController;
  @override
  void initState() {
    tabController = TabController(length: 3, vsync: this);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final theme = ref.read(appThemeDataProvider);

    ref.listen(authProvider, (prev, next) {
      if (next.isAuthenticated && next.authState == .loginSuccess) {
        login(context);
      }
    });
    return Scaffold(
      extendBody: true,
      body: SafeArea(
        bottom: false,
        child: Column(
          mainAxisAlignment: .end,
          children: [
            Container(
              padding: .only(right: 8.w),
              alignment: .topEnd,
              child: IconButton.outlined(
                onPressed: () {
                  context.pop();
                },
                icon: Icon(Icons.home_outlined),
              ),
            ),
            Padding(
              padding: .all(16.r),
              child: Column(
                children: [
                  ClipRRect(
                    borderRadius: .circular(100.r),
                    child: Image.asset(
                      'assets/logo/logo.png',
                      fit: .contain,
                      height: 80.h,
                    ),
                  ),
                  Text('CarCentric', style: theme.textTheme.displaySmall),
                ],
              ),
            ),

            Expanded(
              child: TabBarView(
                physics: NeverScrollableScrollPhysics(),
                controller: tabController,
                children: [
                  LoginSheetWidget(tabController: tabController),
                  ForgetPasswordSheetWidget(tabController: tabController),
                  SignupPage(tabController: tabController),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void login(BuildContext context) {
    context.go(HomePage.path);
  }
}

class ForgetPasswordSheetWidget extends ConsumerWidget {
  final TabController tabController;
  const ForgetPasswordSheetWidget({super.key, required this.tabController});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = ref.read(appThemeDataProvider);
    return Column(
      mainAxisAlignment: .end,
      children: [
        Container(
          alignment: .bottomCenter,
          decoration: BoxDecoration(
            borderRadius: .only(
              topLeft: Radius.circular(24.r),
              topRight: Radius.circular(24.r),
            ),
            color: AppColors.containerBackroundColor,
          ),
          child: Column(
            children: [
              Align(
                alignment: .topStart,
                child: Padding(
                  padding: .only(top: 16.h),
                  child: TextButton.icon(
                    style: ElevatedButton.styleFrom(
                      foregroundColor: AppColors.whiteColor,
                    ),
                    onPressed: () {
                      tabController.animateTo(0);
                    },
                    icon: Icon(Icons.arrow_back_ios_rounded),
                    label: Text(
                      'Back',
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: AppColors.whiteColor,
                      ),
                    ),
                  ),
                ),
              ),
              Center(
                child: Padding(
                  padding: .all(16.h),
                  child: Text(
                    'Forget Password',
                    style: theme.textTheme.displaySmall,
                  ),
                ),
              ),

              Padding(
                padding: .all(16.r),
                child: Column(
                  children: [
                    TextField(
                      decoration: InputDecoration(hintText: 'Username'),
                    ),
                    16.verticalSpace,
                    ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        minimumSize: Size(double.infinity, 42.h),
                      ),
                      child: Text('Next'),
                    ),
                  ],
                ),
              ),

              42.verticalSpace,
            ],
          ),
        ),
      ],
    );
  }
}

class LoginSheetWidget extends ConsumerWidget {
  final TabController tabController;
  LoginSheetWidget({super.key, required this.tabController});

  final TextEditingController userController = .new();
  final TextEditingController passwordController = .new();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.listen(authProvider, ((_, next) {
      if (next.authState == .loginFailed) {
        context.showMySnackBar(
          content: next.errorMessage?.error ?? 'Something went wrong',
        );
      }
    }));
    final theme = ref.read(appThemeDataProvider);
    return Column(
      mainAxisAlignment: .end,
      children: [
        Container(
          alignment: .bottomCenter,

          decoration: BoxDecoration(
            borderRadius: .only(
              topLeft: Radius.circular(24.r),
              topRight: Radius.circular(24.r),
            ),
            color: AppColors.containerBackroundColor,
          ),
          child: Padding(
            padding: .all(16.h),
            child: Column(
              children: [
                Center(
                  child: Padding(
                    padding: .all(16.h),
                    child: Text('Login', style: theme.textTheme.displaySmall),
                  ),
                ),

                Column(
                  spacing: 8.h,
                  children: [
                    TextField(
                      controller: userController,
                      decoration: InputDecoration(hintText: 'Username'),
                    ),
                    TextField(
                      controller: passwordController,
                      decoration: InputDecoration(hintText: 'Password'),
                      obscureText: true,
                    ),
                  ],
                ),

                Align(
                  alignment: .centerLeft,
                  child: TextButton(
                    onPressed: () {
                      tabController.animateTo(1);
                    },
                    child: Text(
                      'Forget password',
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: AppColors.focueButtonColor,
                      ),
                    ),
                  ),
                ),
                ElevatedButton(
                  onPressed: () {
                    final String username = userController.text.trim();
                    final String password = passwordController.text.trim();

                    ref.read(authProvider.notifier).login(username, password);
                  },
                  style: ElevatedButton.styleFrom(
                    minimumSize: Size(double.infinity, 42.h),
                  ),
                  child: Text('Login'),
                ),
                16.verticalSpace,
                Row(
                  children: [
                    Text('Do not have account'),
                    TextButton(
                      onPressed: () {
                        tabController.animateTo(2);
                      },
                      child: Text(
                        'Signup',
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: AppColors.focueButtonColor,
                        ),
                      ),
                    ),
                  ],
                ),
                32.verticalSpace,
              ],
            ),
          ),
        ),
      ],
    );
  }
}
