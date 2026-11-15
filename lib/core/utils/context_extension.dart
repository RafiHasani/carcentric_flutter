import 'package:material_ui/material_ui.dart';

extension ContextExtension on BuildContext {
  bool get isLightTheme => Theme.of(this).brightness == .light ? true : false;

  ThemeData get theme => Theme.of(this);

  TextTheme get textTheme => theme.textTheme;
}
