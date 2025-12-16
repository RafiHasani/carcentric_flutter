import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HomePage extends ConsumerWidget {
  static const String path = '/home';
  const HomePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      body: Column(
        spacing: 24.h,
        mainAxisAlignment: MainAxisAlignment.center,

        children: [
          CircleAvatar(child: Image.asset('assets/images/profile.png')),
        ],
      ),
    );
  }
}
