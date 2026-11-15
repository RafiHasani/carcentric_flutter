import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';

class SvgNetworkWidget extends ConsumerWidget {
  const SvgNetworkWidget({
    super.key,
    this.image,
    required this.fit,
    required this.errorWidgetSize,
    this.height,
    this.width,
    this.placeholder,
    this.imageColor,
  });

  final String? image;
  final BoxFit fit;
  final double errorWidgetSize;
  final double? height;
  final double? width;
  final Widget? placeholder;

  final Color? imageColor;

  bool get _isValidUrl {
    if (image == null || image!.isEmpty) return false;
    return Uri.tryParse(image!)?.hasAbsolutePath ?? false;
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (!_isValidUrl) {
      return _errorWidget();
    }

    return SvgPicture.network(
      clipBehavior: Clip.hardEdge,
      image!,
      fit: fit,
      height: height,
      width: width,
      renderingStrategy: .raster,
      errorBuilder: (_, s, o) => _errorWidget(),
    );
  }

  Widget _errorWidget() {
    return SizedBox(
      height: height,
      width: width,
      child: Center(
        child: ClipRRect(
          child: Icon(
            Icons.broken_image_outlined,
            size: height,
            color: Colors.grey,
          ),
        ),
      ),
    );
  }
}
