import 'package:carcentric_flutter/core/app_providers/app_theme_state.dart';
import 'package:carcentric_flutter/core/constants/app_colors.dart';
import 'package:carcentric_flutter/core/constants/dummy_data.dart';
import 'package:carcentric_flutter/core/utils/context_extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HomePage extends ConsumerWidget {
  static const String path = '/home';
  const HomePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: .all(16.r),
          child: Column(
            spacing: 16.h,
            children: [
              //AppBar
              Row(
                mainAxisAlignment: .spaceBetween,
                children: [
                  Expanded(
                    flex: 8,
                    child: ListTile(
                      leading: CircleAvatar(
                        backgroundColor: Colors.white,
                        radius: 24.r,
                        backgroundImage: Image.asset(
                          'assets/images/profile.png',
                        ).image,
                      ),
                      title: Column(
                        crossAxisAlignment: .start,
                        children: [
                          Text(
                            "Good morning",
                            style: context.theme.textTheme.bodySmall,
                          ),
                          Text(
                            "Mohammad Rafi",
                            style: context.theme.textTheme.titleMedium,
                          ),
                        ],
                      ),
                    ),
                  ),
                  IconButton.outlined(
                    onPressed: () {
                      ref.read(appThemeProvider.notifier).toggleTheme();
                    },
                    icon: Icon(Icons.notifications_on_outlined),
                  ),
                ],
              ),

              TextField(
                decoration: InputDecoration(
                  prefixIcon: Icon(
                    Icons.search_outlined,
                    color: context.theme.primaryColor,
                  ),
                  hintText: "Search for Car",
                ),
              ),
              SizedBox(
                height: 32.h,
                child: ListView.builder(
                  itemCount: carCompanies.length,
                  scrollDirection: Axis.horizontal,
                  itemBuilder: (context, index) {
                    final category = carCompanies[index];
                    return CategoryChipWidget(title: category.title);
                  },
                ),
              ),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("Popular Car", style: context.textTheme.headlineMedium),
                  TextButton(onPressed: () {}, child: Text("See All")),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class CategoryChipWidget extends StatelessWidget {
  final bool isSelected;
  final String title;

  const CategoryChipWidget({
    super.key,
    required this.title,
    this.isSelected = false,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: .symmetric(horizontal: 2.w),
      child: Chip(
        backgroundColor: isSelected
            ? AppColors.containerBackroundColor
            : AppColors.containerBackroundColor,
        label: Text(title, style: context.textTheme.bodyMedium),
        shape: RoundedRectangleBorder(borderRadius: .circular(56.r)),
      ),
    );
  }
}
