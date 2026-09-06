import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class CustomAppBarWidget extends StatelessWidget
    implements PreferredSizeWidget {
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
  Widget build(BuildContext context) {
    return AppBar(
      automaticallyImplyLeading: false,
      leading: IconButton(
        onPressed: () {
          context.pop();
          backButton();
        },
        icon: Icon(Icons.arrow_back_ios_rounded),
      ),
      title: Text(title),
      actions: action,
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(kToolbarHeight);
}
