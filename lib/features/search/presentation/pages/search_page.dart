import 'package:carcentric/core/app_providers/app_theme_data_provider.dart';
import 'package:carcentric/features/search/presentation/widgets/search_page_card_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SearchPage extends ConsumerWidget {
  static const String path = '/search';

  final TextEditingController searchController = .new();

  SearchPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = ref.watch(appThemeDataProvider);
    return Scaffold(
      extendBody: true,
      body: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              TextField(
                controller: searchController,
                maxLines: 1,
                decoration: InputDecoration(
                  prefixIcon: Icon(
                    Icons.search_outlined,
                    color: theme.primaryColor,
                  ),

                  hintText: "Search for Car",
                ),
              ),
              8.verticalSpace,
              Expanded(
                child: GridView.builder(
                  itemCount: 20,
                  itemBuilder: (context, index) {
                    return SearchPageCardWidget();
                  },
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    childAspectRatio: 0.6,
                    mainAxisSpacing: 4.w,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
