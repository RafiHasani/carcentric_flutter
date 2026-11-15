import 'package:material_ui/material_ui.dart';

class HideKeyboardWidget extends StatelessWidget {
  final Widget child;
  final Function()? onCallback;

  const HideKeyboardWidget({super.key, required this.child, this.onCallback});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.translucent,
      onTap: () {
        FocusScopeNode currentFocus = FocusScope.of(context);
        if (!currentFocus.hasPrimaryFocus &&
            currentFocus.focusedChild != null) {
          FocusManager.instance.primaryFocus?.unfocus();
          onCallback?.call();
        }
      },
      child: child,
    );
  }
}
