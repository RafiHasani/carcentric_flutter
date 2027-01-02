import 'dart:ui';

import 'package:carcentric/core/configs/appconfig.dart';
import 'package:carcentric/core/constants/app_colors.dart';
import 'package:carcentric/core/models/car_model.dart';
import 'package:carcentric/presentation/blocs/cubits/app_theme_cubit.dart';
import 'package:carcentric/presentation/blocs/cubits/home_page_cubit.dart';
import 'package:carcentric/presentation/blocs/states/app_theme_state.dart';
import 'package:carcentric/presentation/blocs/states/home_page_state.dart';
import 'package:carcentric/presentation/pages/car_details_page.dart';
import 'package:carcentric/presentation/widgets/cache_network_image_widget.dart';
import 'package:carcentric/presentation/widgets/image_widget.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class CarListingWidget extends StatelessWidget {
  final CarModel item;
  const CarListingWidget({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AppThemeCubit, AppThemeDataState>(
      builder: (context, themeState) {
        final theme = themeState.themeData;

        return SizedBox(
          height: 300.h,
          width: 200.w,
          child: Card(
            clipBehavior: .antiAlias,
            shape: RoundedRectangleBorder(borderRadius: .circular(16.r)),
            child: Stack(
              fit: .loose,
              children: [
                SizedBox(
                  height: 300.h,
                  width: 200.w,
                  child: item.images.isEmpty
                      ? ImageWidget(logo: '')
                      : CachedNetworkImageWidget(
                          image: item.images.first,
                          fit: .cover,
                        ),
                ),

                Padding(
                  padding: .all(4.r),
                  child: Column(
                    mainAxisAlignment: .spaceBetween,
                    children: [
                      Stack(
                        children: [
                          Container(
                            height: 32.h,
                            padding: .symmetric(horizontal: 4.w),
                            decoration: BoxDecoration(
                              borderRadius: .circular(24.r),
                              color: Colors.grey.withAlpha(200),
                            ),
                            child: ImageFiltered(
                              imageFilter: ImageFilter.blur(
                                sigmaX: 4,
                                sigmaY: 10,
                              ),
                              child: Center(),
                            ),
                          ),
                          Container(
                            height: 32.h,
                            padding: .symmetric(horizontal: 8.w),
                            child: Row(
                              mainAxisAlignment: .spaceBetween,
                              children: [
                                Row(
                                  spacing: 8.w,
                                  crossAxisAlignment: .center,
                                  mainAxisAlignment: .center,
                                  children: [
                                    Icon(Icons.currency_exchange_outlined),
                                    Text(
                                      '${item.pricePerDay} \$/d',
                                      style: theme.textTheme.bodySmall,
                                    ),
                                  ],
                                ),

                                Row(
                                  spacing: 8.w,
                                  crossAxisAlignment: .center,
                                  mainAxisAlignment: .center,
                                  children: [
                                    Icon(Icons.location_on_outlined),
                                    Text(
                                      '400 m',
                                      style: theme.textTheme.bodySmall,
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      BlocBuilder<HomePageCubit, HomePageState>(
                        builder: (context, state) {
                          final brand = state.carBrandsList?.firstWhere((item) {
                            return this.item.brand == item.name;
                          });

                          return Container(
                            padding: .only(left: 8.w, right: 4.w),
                            decoration: BoxDecoration(
                              borderRadius: .circular(24.r),
                              color: AppColors.containerBackroundColor
                                  .withAlpha(200),
                            ),
                            child: Row(
                              mainAxisAlignment: .spaceBetween,
                              children: [
                                Row(
                                  spacing: 8.w,
                                  children: [
                                    Container(
                                      height: 32.h,
                                      width: 38.w,
                                      padding: .all(4.r),
                                      decoration: BoxDecoration(
                                        color: theme.primaryColor,
                                        borderRadius: .circular(60.r),
                                      ),
                                      child: ImageWidget(
                                        height: 32.h,
                                        width: 28.w,
                                        logo: Appconfig().getImageUrl(
                                          brand?.logoUrl ?? '',
                                        ),
                                      ),
                                    ),
                                    Column(
                                      children: [
                                        Text(
                                          item.title,
                                          overflow: .ellipsis,
                                          style: theme.textTheme.bodySmall
                                              ?.copyWith(fontSize: 8.sp),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),

                                IconButton.filled(
                                  style: IconButton.styleFrom(
                                    backgroundColor: AppColors.focueButtonColor,
                                    foregroundColor: Colors.black,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: .circular(32.r),
                                    ),
                                  ),
                                  iconSize: 14.r,
                                  onPressed: () {
                                    context.push(
                                      CarDetailsPage.path,
                                      extra: item,
                                    );
                                  },
                                  icon: Icon(Icons.arrow_outward_outlined),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
