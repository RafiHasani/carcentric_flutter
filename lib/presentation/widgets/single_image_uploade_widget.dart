import 'package:carcentric/core/app_providers/app_theme_data_provider.dart';
import 'package:carcentric/presentation/providers/single_upload_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';
import 'package:material_ui/material_ui.dart';

class SingleImageUploadWidget extends ConsumerWidget {
  const SingleImageUploadWidget({
    super.key,
    required this.image,
    required this.imageKey,
  });

  final XFile image;
  final String imageKey;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // final uploadState = ref.watch(singleUploadProvider(imageKey));
    final theme = ref.read(appThemeDataProvider);

    // debugPrint('WATCH-BUILD key="$imageKey" progress=${uploadState.progress}');

    // ref.listen(singleUploadProvider(imageKey), (prev, next) {
    //   debugPrint(
    //     'LISTEN key="$imageKey" prev=${prev?.progress} next=${next.progress}',
    //   );
    // });

    return Consumer(
      builder: (context, ref, _) {
        final uploadState = ref.watch(singleUploadProvider(imageKey));
        return Padding(
          padding: .symmetric(horizontal: 4.w),
          child: Container(
            width: 130.w,
            height: 120.h,
            color: Colors.black,
            child: Center(
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  spacing: 8.h,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      '${(uploadState.progress * 100).toStringAsFixed(1)}%',
                      style: const TextStyle(color: Colors.white, fontSize: 24),
                    ),
                    LinearProgressIndicator(value: uploadState.progress),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );

    // return SizedBox(
    //   width: 120,
    //   height: 100,
    //   child: Stack(
    //     children: [
    //       Image.file(File(image.path), fit: .cover),
    //       Align(
    //         alignment: Alignment.bottomCenter,
    //         child: Padding(
    //           padding: EdgeInsets.only(bottom: 20.h),
    //           child: Row(
    //             spacing: 4.w,
    //             mainAxisSize: MainAxisSize.min,
    //             children: [
    //               Container(
    //                 width: 70.w,
    //                 decoration: BoxDecoration(
    //                   border: Border.all(color: Colors.white, width: 1),
    //                   borderRadius: BorderRadius.circular(8.r),
    //                 ),
    //                 child: ClipRRect(
    //                   borderRadius: BorderRadius.circular(8.r),
    //                   child: LinearProgressIndicator(
    //                     minHeight: 8.h,
    //                     backgroundColor: Colors.transparent,
    //                     color: Colors.blue,
    //                     value: (progress),
    //                   ),
    //                 ),
    //               ),
    //               Text('${(progress)}%', style: theme.textTheme.bodySmall),
    //             ],
    //           ),
    //         ),
    //       ),
    //     ],
    //   ),
    // );
  }
}
