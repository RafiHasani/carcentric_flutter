import 'package:carcentric/presentation/blocs/cubits/app_theme_cubit.dart';
import 'package:carcentric/presentation/blocs/states/app_theme_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class CustomAppBarWidget extends StatelessWidget
    implements PreferredSizeWidget {
  final String title;
  final List<Widget> action;
  final Function()? backButton;

  const CustomAppBarWidget({
    super.key,
    required this.title,
    required this.action,
    required this.backButton,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AppThemeCubit, AppThemeDataState>(
      builder: (context, themestate) {
        final theme = themestate.themeData;
        return AppBar(
          backgroundColor: theme.scaffoldBackgroundColor,
          automaticallyImplyLeading: false,
          leading: IconButton(
            onPressed: () {
              if (backButton != null) {
                backButton?.call();
              } else {
                context.pop();
              }
            },
            icon: Icon(
              Icons.arrow_back_ios_rounded,
              color: theme.colorScheme.inversePrimary,
            ),
          ),
          title: Text(title, style: theme.textTheme.headlineSmall),
          actions: action,
        );
      },
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(kToolbarHeight);
}
