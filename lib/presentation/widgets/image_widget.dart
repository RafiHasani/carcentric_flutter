import 'package:carcentric/presentation/widgets/svg_network_widget.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class ImageWidget extends StatelessWidget {
  final String logo;
  final double height;
  final double width;
  final Color? color;
  const ImageWidget({
    super.key,
    required this.logo,
    this.height = 20,
    this.width = 20,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    return logo != ''
        ? logo.contains('svg')
              ? SizedBox(
                  height: height,
                  width: width,
                  child: SvgNetworkWidget(
                    image: logo,
                    width: width,
                    height: height,
                    fit: .contain,
                    errorWidgetSize: 20.h,
                    imageColor: Colors.white,
                  ),
                )
              : SizedBox(
                  height: 28.h,
                  width: 28.w,
                  child: Image.asset(logo, color: color),
                )
        : SizedBox(
            height: height,
            width: width,
            child: Image.asset(
              height: height,
              width: width,
              fit: .cover,
              'assets/logo/logo.png',
            ),
          );
  }
}
