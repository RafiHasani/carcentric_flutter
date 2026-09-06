import 'package:carcentric/presentation/widgets/custom_appbar_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AddCarPage extends StatelessWidget {
  static const String path = '/AddCarPage';
  const AddCarPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBarWidget(
        title: 'Add Car',
        action: [],
        backButton: () {},
      ),
      body: Padding(
        padding: .all(8.h),
        child: Column(
          spacing: 8,
          children: [TextField(), TextField(), TextField()],
        ),
      ),
    );
  }
}
