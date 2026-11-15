import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class LoaderWidget extends ConsumerWidget {
  final bool isLoading;
  final Widget child;

  const LoaderWidget({super.key, required this.isLoading, required this.child});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Stack(
        children: [
          child,
          if (isLoading)
            Container(
              color: Colors.grey.withAlpha(120),
              height: 1.sh,
              width: 1.sw,
              child: Center(
                child: CircularProgressIndicator(color: Colors.white),
              ),
            ),
        ],
      ),
    );
  }
}
