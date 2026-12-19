import 'package:carcentric/core/configs/appconfig.dart';
import 'package:carcentric/core/models/user_model.dart';
import 'package:carcentric/presentation/blocs/cubits/app_theme_cubit.dart';
import 'package:carcentric/presentation/blocs/cubits/auth_cubit.dart';
import 'package:carcentric/presentation/pages/home_page.dart';
import 'package:carcentric/presentation/widgets/splash_dots_loader_widget.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class SplashPage extends StatefulWidget {
  static const String path = '/splashpage';
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      try {
        _appInitiate();
      } catch (_) {}
    });
  }

  Future<void> _appInitiate() async {
    await _getAuthData();
  }

  Future<bool> _getAuthData() async {
    final auth = context.read<AuthCubit>();

    try {
      auth.getAuthFromLocalStorage();

      if (Appconfig().token != null && Appconfig().user != null) {
        final String authToken = Appconfig().token!;
        final UserModel user = Appconfig().user!;

        await auth.changeStateToAuth(user: user, token: authToken);

        if (!mounted) return false;
        await Future.delayed(const Duration(seconds: 1));
        if (!mounted) return false;
        navigateTo(HomePage.path);

        return true;
      } else {
        await Future.delayed(const Duration(seconds: 1));
        if (!mounted) return false;
        navigateTo(HomePage.path);

        return false;
      }
    } catch (_) {
      return false;
    }
  }

  void navigateTo(String path) {
    if (!mounted) return;
    context.go(path);
  }

  @override
  Widget build(BuildContext context) {
    final theme = context.watch<AppThemeCubit>().state.themeData;

    return Scaffold(
      extendBody: true,
      extendBodyBehindAppBar: true,
      body: Stack(
        fit: .expand,
        children: [
          Column(
            mainAxisAlignment: .center,
            children: [
              ClipRRect(
                borderRadius: .circular(100.r),
                child: CircleAvatar(
                  radius: 100.w,
                  child: Image.asset('assets/logo/logo.png', fit: .contain),
                ),
              ),
              Text("CarCentric", style: theme.textTheme.headlineLarge),
            ],
          ),
          PositionedDirectional(
            start: 0,
            end: 0,
            bottom: 16.h,
            child: SplashDotsLoaderWidget(size: 10, color: theme.focusColor),
          ),
        ],
      ),
    );
  }
}
