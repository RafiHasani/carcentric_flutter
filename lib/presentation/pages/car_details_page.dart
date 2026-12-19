import 'package:carcentric/core/models/car_model.dart';
import 'package:carcentric/presentation/blocs/cubits/app_theme_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class CarDetailsPage extends StatefulWidget {
  static const String path = '/CarDetailsPage';
  const CarDetailsPage({super.key, required this.car});

  final CarModel car;

  @override
  State<CarDetailsPage> createState() => _CarDetailsPageState();
}

class _CarDetailsPageState extends State<CarDetailsPage> {
  @override
  Widget build(BuildContext context) {
    final theme = context.watch<AppThemeCubit>().state.themeData;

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
