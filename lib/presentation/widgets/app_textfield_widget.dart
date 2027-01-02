import 'package:material_ui/material_ui.dart';

class AppTextFormField extends StatelessWidget {
  const AppTextFormField({
    super.key,
    this.controller,
    this.validator,
    this.hintText,
    this.keyboardType,
    this.style,
    this.decoration,
    this.canPaste = false,
    this.maxLines,
    this.maxLength,
  });

  final TextEditingController? controller;
  final String? Function(String?)? validator;
  final String? hintText;
  final TextInputType? keyboardType;
  final TextStyle? style;
  final InputDecoration? decoration;
  final bool canPaste;

  final int? maxLines;
  final int? maxLength;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      validator: validator,
      keyboardType: keyboardType,
      style: style,
      maxLines: maxLines ?? 1,
      maxLength: maxLength,
      decoration: decoration ?? InputDecoration(hintText: hintText),
      contextMenuBuilder: (context, editableTextState) {
        if (canPaste == false) {
          return const SizedBox.shrink();
        } else {
          return AdaptiveTextSelectionToolbar.editableText(
            editableTextState: editableTextState,
          );
        }
      },
    );
  }
}
