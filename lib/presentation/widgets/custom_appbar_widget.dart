import 'package:carcentric/core/app_providers/app_theme_data_provider.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class CustomAppBarWidget extends ConsumerWidget implements PreferredSizeWidget {
  final String title;
  final List<Widget> action;
  final Function() backButton;
  const CustomAppBarWidget({
    super.key,
    required this.title,
    required this.action,
    required this.backButton,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = ref.read(appThemeDataProvider);
    return AppBar(
      automaticallyImplyLeading: false,
      leading: IconButton(
        onPressed: () {
          context.pop();
          backButton();
        },
        icon: Icon(
          Icons.arrow_back_ios_rounded,
          color: theme.colorScheme.inversePrimary,
        ),
      ),
      title: Text(title, style: theme.textTheme.headlineSmall),
      actions: action,
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(kToolbarHeight);
}
