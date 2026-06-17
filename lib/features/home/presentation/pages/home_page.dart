import 'package:carcentric/core/app_providers/app_theme_state.dart';
import 'package:carcentric/core/constants/dummy_data.dart';
import 'package:carcentric/core/utils/context_extension.dart';
import 'package:carcentric/core/widgets/hide_keyboard_widget.dart';
import 'package:carcentric/features/home/presentation/widgets/category_chip_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HomePage extends ConsumerStatefulWidget {
  static final String path = '/home';
  const HomePage({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _StateHomePage();
}

class _StateHomePage extends ConsumerState<HomePage> {
  TextEditingController searchController = .new();

  @override
  void initState() {
    super.initState();
    carCompanies.sort((a, b) => a.title.compareTo(b.title));
  }

  @override
  Widget build(BuildContext context) {
    return HideKeyboardWidget(
      onCallback: () {
        print('search called');
      },
      child: Scaffold(
        body: RefreshIndicator.adaptive(
          onRefresh: () async {},
          child: SafeArea(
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
                    controller: searchController,
                    maxLines: 1,

                    onEditingComplete: () {
                      if (searchController.text.isNotEmpty) {
                        print('search called');
                      }
                    },
                    decoration: InputDecoration(
                      prefixIcon: Icon(
                        Icons.search_outlined,
                        color: context.theme.primaryColor,
                      ),

                      suffixIcon: IconButton(
                        onPressed: () {
                          searchController.clear();
                        },
                        icon: Icon(
                          Icons.clear,
                          color: context.theme.primaryColor,
                        ),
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
                      Text(
                        "Recently added",
                        style: context.textTheme.headlineMedium,
                      ),
                      TextButton(onPressed: () {}, child: Text("See All")),
                    ],
                  ),

                  // Row(
                  //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  //   children: [
                  //     Text("Popular Car", style: context.textTheme.headlineMedium),
                  //     TextButton(onPressed: () {}, child: Text("See All")),
                  //   ],
                  // ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
