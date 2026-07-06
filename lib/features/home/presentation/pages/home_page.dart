import 'package:carcentric/core/app_providers/app_theme_data_provider.dart';
import 'package:carcentric/core/app_providers/app_theme_provider.dart';
import 'package:carcentric/core/constants/app_colors.dart';
import 'package:carcentric/core/models/car_brand_model.dart';
import 'package:carcentric/core/utils/context_extension.dart';
import 'package:carcentric/core/widgets/hide_keyboard_widget.dart';
import 'package:carcentric/features/home/presentation/providers/home_page_provider.dart';
import 'package:carcentric/features/home/presentation/widgets/car_listing_widget.dart';
import 'package:carcentric/features/home/presentation/widgets/category_chip_widget.dart';
import 'package:carcentric/features/search/presentation/pages/search_page.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class HomePage extends ConsumerStatefulWidget {
  static final String path = '/home';
  const HomePage({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _StateHomePage();
}

class _StateHomePage extends ConsumerState<HomePage> {
  TextEditingController searchController = .new();

  ValueNotifier<int> selectedBrandIndex = ValueNotifier<int>(0);
  final PageController controller = PageController(
    initialPage: 10,
    viewportFraction: 0.60,
  );
  ValueNotifier<int> focusedCarIndex = ValueNotifier<int>(0);

  @override
  void initState() {
    Future.microtask(() async {
      await loadData();
    });
    super.initState();
  }

  Future<void> loadData() async {
    final futures = <Future>[];
    final provider = ref.read(homePageProvider.notifier);

    futures.add(provider.getCarBrands());

    futures.add(
      provider.getRecentlyAddedCars(query: CarBrandModel(name: 'all')),
    );

    await Future.wait(futures);
  }

  getRecentlyAddedCarsByBrand(CarBrandModel brand) {
    ref.read(homePageProvider.notifier).getRecentlyAddedCars(query: brand);
  }

  @override
  Widget build(BuildContext context) {
    final homeProvider = ref.watch(homePageProvider);
    final brandList = homeProvider.carBrandsResponseModel?.data ?? [];
    final recentlyAddedCars = homeProvider.recentlyAddedCars?.data?.data ?? [];

    return HideKeyboardWidget(
      onCallback: () {},
      child: Scaffold(
        extendBody: true,
        extendBodyBehindAppBar: true,
        body: RefreshIndicator.adaptive(
          displacement: 56.h,
          onRefresh: () async {
            debugPrint('Refresh called in home');
          },
          child: CustomScrollView(
            slivers: [
              SliverAppBar(
                pinned: true,
                floating: true,
                titleSpacing: 0,
                title: AppBarTitleWidget(),
                expandedHeight: 100.h,
                flexibleSpace: FlexibleSpaceBar(
                  background: Padding(
                    padding: .symmetric(horizontal: 12.w),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        8.verticalSpace,
                        GestureDetector(
                          onTap: () {
                            context.go(SearchPage.path);
                          },
                          child: TextField(
                            controller: searchController,
                            enabled: false,
                            maxLines: 1,
                            decoration: InputDecoration(
                              prefixIcon: Icon(
                                Icons.search_outlined,
                                color: context.theme.primaryColor,
                              ),

                              hintText: "Search for Car",
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              SliverToBoxAdapter(child: 8.verticalSpace),

              // Brands list
              SliverToBoxAdapter(
                child: SizedBox(
                  height: 32.h,
                  child: ListView.builder(
                    itemCount: brandList.length,
                    scrollDirection: Axis.horizontal,
                    itemBuilder: (context, index) {
                      final item = brandList[index];
                      return GestureDetector(
                        onTap: () {
                          selectedBrandIndex.value = index;
                          final brand = brandList[index];
                          getRecentlyAddedCarsByBrand(brand);
                        },
                        child: ValueListenableBuilder(
                          valueListenable: selectedBrandIndex,
                          builder:
                              (BuildContext context, value, Widget? child) {
                                return BrandsChipWidget(
                                  key: ValueKey(item.name),
                                  brand: item,
                                  isSelected: selectedBrandIndex.value == index,
                                );
                              },
                        ),
                      );
                    },
                  ),
                ),
              ),

              SliverToBoxAdapter(
                child: Column(
                  children: [
                    16.verticalSpace,
                    Padding(
                      padding: .symmetric(horizontal: 8.w),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "Recently added",
                            style: context.textTheme.headlineMedium,
                          ),
                          TextButton(
                            onPressed: () => context.go(SearchPage.path),
                            child: Text("See All"),
                          ),
                        ],
                      ),
                    ),
                    16.verticalSpace,

                    CarouselSlider.builder(
                      options: CarouselOptions(
                        height: 300.h,
                        aspectRatio: 16 / 9,
                        viewportFraction: 0.6,
                        enableInfiniteScroll: true,
                        reverse: false,
                        autoPlay: false,
                        autoPlayInterval: Duration(seconds: 3),
                        autoPlayAnimationDuration: Duration(milliseconds: 800),
                        autoPlayCurve: Curves.fastOutSlowIn,
                        enlargeCenterPage: true,
                        enlargeFactor: 0.15,
                        onPageChanged: (index, reason) {},
                        scrollDirection: Axis.horizontal,
                      ),
                      itemCount: recentlyAddedCars.length,
                      itemBuilder:
                          (BuildContext context, int index, int realIndex) {
                            final item = recentlyAddedCars[index];
                            return CarListingWidget(item: item);
                          },
                    ),
                    16.verticalSpace,
                  ],
                ),
              ),

              // SliverToBoxAdapter(
              //   child: Padding(
              //     padding: .symmetric(horizontal: 8.w),
              //     child: Divider(color: AppColors.containerBackroundColor),
              //   ),
              // ),

              // SliverToBoxAdapter(
              //   child: Column(
              //     children: [
              //       Padding(
              //         padding: .symmetric(horizontal: 8.w),
              //         child: Row(
              //           mainAxisAlignment: MainAxisAlignment.spaceBetween,
              //           children: [
              //             Text(
              //               "Popular Car",
              //               style: context.textTheme.headlineMedium,
              //             ),
              //             TextButton(
              //               onPressed: () => context.go(SearchPage.path),
              //               child: Text("See All"),
              //             ),
              //           ],
              //         ),
              //       ),

              //       16.verticalSpace,
              //       SizedBox(
              //         height: 260.h,
              //         child: ListView.builder(
              //           scrollDirection: .horizontal,
              //           itemCount: 20,
              //           padding: .symmetric(horizontal: 4.w),
              //           itemBuilder: (context, index) {
              //             return Padding(
              //               padding: .symmetric(horizontal: 4.w),
              //               child: CarListingWidget(item: CarModel()),
              //             );
              //           },
              //         ),
              //       ),
              //       24.verticalSpace,
              //     ],
              //   ),
              // ),
              SliverToBoxAdapter(child: 60.verticalSpace),
            ],
          ),
        ),
      ),
    );
  }
}

class AppBarTitleWidget extends ConsumerWidget {
  const AppBarTitleWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = ref.watch(appThemeDataProvider);
    return Padding(
      padding: .symmetric(horizontal: 16.w),
      child: Row(
        mainAxisAlignment: .spaceBetween,
        crossAxisAlignment: .center,
        children: [
          Row(
            spacing: 8.w,
            children: [
              CircleAvatar(
                radius: 20.r,
                backgroundImage: Image.asset('assets/images/profile.png').image,
              ),

              Column(
                crossAxisAlignment: .start,
                mainAxisAlignment: .center,
                children: [
                  Text("Good morning", style: theme.textTheme.bodySmall),
                  Text("Mohammad Rafi", style: theme.textTheme.titleMedium),
                ],
              ),
            ],
          ),

          Row(
            children: [
              IconButton.outlined(
                onPressed: () {
                  ref.read(appThemeProvider.notifier).toggleTheme();
                },
                icon: Icon(Icons.notifications_on_outlined),
              ),

              IconButton.outlined(
                onPressed: () {
                  ref.read(appThemeProvider.notifier).toggleTheme();
                },
                icon: Row(
                  children: [Icon(Icons.car_rental_outlined), Icon(Icons.add)],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
