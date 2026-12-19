// import 'dart:io';

// import 'package:carcentric/core/app_providers/app_theme_data_provider.dart';
// import 'package:carcentric/presentation/providers/car_provider.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:image_picker/image_picker.dart';
// import 'package:material_ui/material_ui.dart';

// class ImageCardViewWidget extends ConsumerWidget {
//   const ImageCardViewWidget({
//     super.key,
//     required this.image,
//     required this.imageKey,
//   });

//   final XFile image;
//   final String imageKey;

//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final theme = ref.read(appThemeDataProvider);

//     return SizedBox(
//       height: 140.h,
//       width: 120.w,
//       child: Stack(
//         children: [
//           SizedBox(
//             height: 140.h,
//             width: 120.w,
//             child: Card(
//               clipBehavior: .antiAliasWithSaveLayer,
//               child: Image.file(File(image.path), fit: .cover),
//             ),
//           ),
//           Align(
//             alignment: .topEnd,
//             child: SizedBox(
//               height: 20.h,
//               width: 20.w,
//               child: Padding(
//                 padding: .directional(top: 8.h, end: 8.w),
//                 child: IconButton.filled(
//                   padding: .zero,
//                   iconSize: 12.r,
//                   onPressed: () {},
//                   icon: Icon(Icons.close),
//                 ),
//               ),
//             ),
//           ),

//           ref
//               .watch(carStreamProvider)
//               .when(
//                 data: (progress) {
//                   print(progress);
//                   return Align(
//                     alignment: Alignment.bottomCenter,
//                     child: Padding(
//                       padding: EdgeInsets.only(bottom: 20.h),
//                       child: Row(
//                         spacing: 4.w,
//                         mainAxisSize: MainAxisSize.min,
//                         children: [
//                           Container(
//                             width: 70.w,
//                             decoration: BoxDecoration(
//                               border: Border.all(color: Colors.white, width: 1),
//                               borderRadius: BorderRadius.circular(8.r),
//                             ),
//                             child: ClipRRect(
//                               borderRadius: BorderRadius.circular(8.r),
//                               child: LinearProgressIndicator(
//                                 minHeight: 8.h,
//                                 backgroundColor: Colors.transparent,
//                                 color: Colors.blue,
//                                 value: (progress[imageKey]),
//                               ),
//                             ),
//                           ),
//                           Text(
//                             '${(progress[imageKey])}%',
//                             style: theme.textTheme.bodySmall,
//                           ),
//                         ],
//                       ),
//                     ),
//                   );
//                 },
//                 error: (Object error, StackTrace stackTrace) {
//                   return IconButton.outlined(
//                     onPressed: () {},
//                     icon: Icon(Icons.refresh),
//                   );
//                 },
//                 loading: () => Center(child: const CircularProgressIndicator()),
//               ),
//         ],
//       ),
//     );
//   }
// }
