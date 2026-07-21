import 'package:carcentric/core/app_providers/app_theme_data_provider.dart';
import 'package:carcentric/core/models/car_model.dart';
import 'package:carcentric/presentation/widgets/cache_network_image_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class CarDetailsPage extends ConsumerStatefulWidget {
  static const String path = '/CarDetailsPage';
  const CarDetailsPage({super.key, required this.car});

  final CarModel car;

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _CarDetailsPageState();
}

class _CarDetailsPageState extends ConsumerState<CarDetailsPage> {
  @override
  Widget build(BuildContext context) {
    final theme = ref.read(appThemeDataProvider);
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: .fromHeight(56.h),
        child: SafeArea(
          child: Row(
            mainAxisAlignment: .spaceBetween,
            children: [
              IconButton.outlined(
                onPressed: () {
                  context.pop();
                },
                icon: Icon(Icons.arrow_back_ios_new_outlined),
              ),

              Text('Car Details', style: theme.textTheme.titleLarge),

              IconButton.outlined(
                onPressed: () {},
                icon: Icon(Icons.thumb_up_alt_outlined),
              ),
            ],
          ),
        ),
      ),
      body: Column(
        crossAxisAlignment: .center,
        children: [
          PageView.builder(
            itemBuilder: (context, index) {
              return Text("car detial");
            },
          ),
        ],
      ),
    );
  }
}
