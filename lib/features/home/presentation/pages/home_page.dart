import 'package:carcentric/core/app_providers/app_theme_data_provider.dart';
import 'package:carcentric/core/app_providers/app_theme_provider.dart';
import 'package:carcentric/core/constants/app_colors.dart';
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

    futures.add(ref.read(homePageProvider.notifier).getCarBrands());

    // futures.add(
    //   ref
    //       .read(productPageProvider.notifier)
    //       .getProducteFeaturedMostSold(qeury: {'sort': 'sales'}),
    // );

    await Future.wait(futures);
  }

  @override
  Widget build(BuildContext context) {
    ref.watch(appThemeDataProvider);
    final homeProvider = ref.watch(homePageProvider);
    final brandList = homeProvider.carBrandsResponseModel?.data ?? [];

    return HideKeyboardWidget(
      onCallback: () {},
      child: Scaffold(
        body: RefreshIndicator.adaptive(
          onRefresh: () async {},
          child: SafeArea(
            child: CustomScrollView(
              slivers: [
                SliverAppBar(
                  pinned: true,
                  floating: true,
                  titleSpacing: 0,
                  title: AppBarTitleWidget(),
                  expandedHeight: 80.h,
                  flexibleSpace: FlexibleSpaceBar(
                    background: Padding(
                      padding: .symmetric(horizontal: 12.w),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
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

                SliverToBoxAdapter(child: 16.verticalSpace),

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
                          },
                          child: ValueListenableBuilder(
                            valueListenable: selectedBrandIndex,
                            builder:
                                (BuildContext context, value, Widget? child) {
                                  return CategoryChipWidget(
                                    key: ValueKey(item.name),
                                    brand: item,
                                    isSelected:
                                        selectedBrandIndex.value == index,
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
                              onPressed: () {},
                              child: Text("See All"),
                            ),
                          ],
                        ),
                      ),

                      CarouselSlider.builder(
                        options: CarouselOptions(
                          height: 260.h,
                          aspectRatio: 16 / 9,
                          viewportFraction: 0.6,
                          initialPage: 10,
                          enableInfiniteScroll: true,
                          reverse: false,
                          autoPlay: false,
                          autoPlayInterval: Duration(seconds: 3),
                          autoPlayAnimationDuration: Duration(
                            milliseconds: 800,
                          ),
                          autoPlayCurve: Curves.fastOutSlowIn,
                          enlargeCenterPage: true,
                          enlargeFactor: 0.2,
                          onPageChanged: (index, reason) {},
                          scrollDirection: Axis.horizontal,
                        ),
                        itemCount: 20,
                        itemBuilder:
                            (BuildContext context, int index, int realIndex) {
                              return CarListingWidget();
                            },
                      ),
                    ],
                  ),
                ),

                SliverToBoxAdapter(
                  child: Padding(
                    padding: .symmetric(horizontal: 8.w),
                    child: Divider(color: AppColors.containerBackroundColor),
                  ),
                ),
                SliverToBoxAdapter(
                  child: Column(
                    children: [
                      Padding(
                        padding: .symmetric(horizontal: 8.w),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              "Popular Car",
                              style: context.textTheme.headlineMedium,
                            ),
                            TextButton(
                              onPressed: () {},
                              child: Text("See All"),
                            ),
                          ],
                        ),
                      ),

                      8.verticalSpace,
                      SizedBox(
                        height: 260.h,
                        child: ListView.builder(
                          scrollDirection: .horizontal,
                          itemCount: 20,
                          itemBuilder: (context, index) {
                            return CarListingWidget();
                          },
                        ),
                      ),
                    ],
                  ),
                ),

                SliverToBoxAdapter(
                  child: Padding(
                    padding: .symmetric(horizontal: 8.w),
                    child: Divider(color: AppColors.containerBackroundColor),
                  ),
                ),

                SliverToBoxAdapter(child: 60.verticalSpace),
              ],
            ),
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
                backgroundColor: Colors.white,
                radius: 16.r,
                backgroundImage: Image.asset('assets/images/profile.png').image,
              ),

              Column(
                crossAxisAlignment: .start,
                mainAxisAlignment: .center,
                children: [
                  Text(
                    "Good morning",
                    style: context.theme.textTheme.bodySmall?.copyWith(
                      fontSize: 9.sp,
                    ),
                  ),
                  Text(
                    "Mohammad Rafi",
                    style: context.theme.textTheme.titleMedium?.copyWith(
                      fontSize: 12.sp,
                    ),
                  ),
                ],
              ),
            ],
          ),

          IconButton.outlined(
            onPressed: () {
              ref.read(appThemeProvider.notifier).toggleTheme();
            },
            icon: Icon(Icons.notifications_on_outlined),
          ),
        ],
      ),
    );
  }
}
