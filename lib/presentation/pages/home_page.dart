import 'package:carcentric/core/models/car_brand_model.dart';
import 'package:carcentric/core/utils/context_extension.dart';
import 'package:carcentric/presentation/blocs/cubits/app_theme_cubit.dart';
import 'package:carcentric/presentation/blocs/cubits/home_page_cubit.dart';
import 'package:carcentric/presentation/blocs/states/app_theme_state.dart';
import 'package:carcentric/presentation/blocs/states/home_page_state.dart';
import 'package:carcentric/presentation/pages/search_page.dart';
import 'package:carcentric/presentation/widgets/car_listing_widget.dart';
import 'package:carcentric/presentation/widgets/category_chip_widget.dart';
import 'package:carcentric/presentation/widgets/home_page_appbar_widget.dart';
import 'package:carcentric/presentation/widgets/hide_keyboard_widget.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class HomePage extends StatefulWidget {
  static final String path = '/home';
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _StateHomePage();
}

class _StateHomePage extends State<HomePage> {
  final TextEditingController searchController = TextEditingController();

  final ValueNotifier<int>? selectedBrandIndex = ValueNotifier<int>(-1);
  final PageController controller = PageController(
    initialPage: 10,
    viewportFraction: 0.60,
  );
  final ValueNotifier<int> focusedCarIndex = ValueNotifier<int>(0);

  @override
  void initState() {
    Future.microtask(() async {
      await loadData();
    });
    super.initState();
  }

  Future<void> loadData() async {
    final futures = <Future>[];
    final cubit = context.read<HomePageCubit>();

    futures.add(cubit.getCarBrands());
    futures.add(cubit.getRecentlyAddedCars(query: CarBrandModel(name: 'all')));

    await Future.wait(futures);
  }

  void getRecentlyAddedCarsByBrand(CarBrandModel brand) {
    context.read<HomePageCubit>().getRecentlyAddedCars(query: brand);
  }

  @override
  Widget build(BuildContext context) {
    return HideKeyboardWidget(
      onCallback: () {},
      child: Scaffold(
        extendBody: true,
        extendBodyBehindAppBar: true,
        body: BlocBuilder<AppThemeCubit, AppThemeDataState>(
          builder: (context, themeState) {
            final theme = themeState.themeData;
            return BlocBuilder<HomePageCubit, HomePageState>(
              builder: (context, homeState) {
                final brandList = homeState.carBrandsList ?? [];
                final recentlyAddedCars =
                    homeState.recentlyAddedCars?.data?.data ?? [];

                return RefreshIndicator.adaptive(
                  displacement: 56.h,
                  onRefresh: () async {
                    await loadData();
                  },
                  child: CustomScrollView(
                    slivers: [
                      SliverAppBar(
                        pinned: true,
                        floating: true,
                        titleSpacing: 0,
                        backgroundColor: theme.scaffoldBackgroundColor,

                        title: HomePageAppbarWidget(),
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
                                  if (selectedBrandIndex?.value == index) {
                                    selectedBrandIndex?.value = -1;

                                    getRecentlyAddedCarsByBrand(
                                      CarBrandModel(name: 'all'),
                                    );
                                  } else {
                                    selectedBrandIndex?.value = index;
                                    final brand = brandList[index];
                                    getRecentlyAddedCarsByBrand(brand);
                                  }
                                },
                                child: ValueListenableBuilder(
                                  valueListenable:
                                      selectedBrandIndex ??
                                      ValueNotifier<int>(-1),
                                  builder: (context, value, child) {
                                    return BrandsChipWidget(
                                      key: ValueKey(item.name),
                                      brand: item,
                                      isSelected:
                                          selectedBrandIndex?.value == index,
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
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    "Recently added",
                                    style: context.textTheme.headlineMedium,
                                  ),
                                  TextButton(
                                    onPressed: () =>
                                        context.go(SearchPage.path),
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
                                enableInfiniteScroll: false,
                                reverse: false,
                                autoPlay: false,
                                autoPlayAnimationDuration: Duration(
                                  milliseconds: 800,
                                ),
                                autoPlayCurve: Curves.fastOutSlowIn,
                                enlargeCenterPage: true,
                                enlargeFactor: 0.15,
                                onPageChanged: (index, reason) {},
                                scrollDirection: Axis.horizontal,
                              ),
                              itemCount: recentlyAddedCars.length,
                              itemBuilder: (context, index, realIndex) {
                                final item = recentlyAddedCars[index];
                                return CarListingWidget(item: item);
                              },
                            ),
                            16.verticalSpace,
                          ],
                        ),
                      ),

                      SliverToBoxAdapter(child: 60.verticalSpace),
                    ],
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}
