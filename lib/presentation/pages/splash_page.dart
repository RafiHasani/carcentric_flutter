import 'package:carcentric/core/app_providers/app_theme_data_provider.dart';
import 'package:carcentric/core/configs/appconfig.dart';
import 'package:carcentric/core/models/user_model.dart';
import 'package:carcentric/presentation/pages/home_page.dart';
import 'package:carcentric/presentation/providers/auth_provider.dart';
import 'package:carcentric/presentation/widgets/splash_dots_loader_widget.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class SplashPage extends ConsumerStatefulWidget {
  static const String path = '/splashpage';
  const SplashPage({super.key});

  @override
  ConsumerState createState() => _SplashPageState();
}

class _SplashPageState extends ConsumerState<SplashPage> {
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
    final auth = ref.watch(authProvider.notifier);

    try {
      auth.getAuthFromLocalStorage();

      if (Appconfig().token != null && Appconfig().user != null) {
        String authToken = Appconfig().token!;
        UserModel user = Appconfig().user!;

        auth.changeStateToAuth(user: user, token: authToken);

        await Future.delayed(Duration(seconds: 1)).then((_) {
          navigateTo(HomePage.path);
        });

        return true;
      } else {
        await Future.delayed(Duration(seconds: 1)).then((_) {
          navigateTo(HomePage.path);
        });

        return false;
      }
    } catch (_) {}

    return false;
  }

  void navigateTo(String path) {
    context.go(path);
  }

  @override
  Widget build(BuildContext context) {
    final theme = ref.read(appThemeDataProvider);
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

              //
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
