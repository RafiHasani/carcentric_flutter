import 'package:carcentric/core/constants/enums.dart';
import 'package:carcentric/core/models/car_model.dart';
import 'package:carcentric/presentation/blocs/cubits/app_theme_cubit.dart';
import 'package:carcentric/presentation/pages/car_feature_card_widget.dart';
import 'package:carcentric/presentation/widgets/cache_network_image_widget.dart';
import 'package:carcentric/presentation/widgets/custom_appbar_widget.dart';
import 'package:carcentric/presentation/widgets/image_widget.dart';
import 'package:carcentric/presentation/widgets/slider_button_widget.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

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

    final pageController = PageController(initialPage: 0);

    return Scaffold(
      extendBody: true,
      appBar: CustomAppBarWidget(
        title: 'Car Details',
        action: [
          IconButton.outlined(
            onPressed: () {},
            icon: Icon(Icons.thumb_up_alt_outlined),
          ),
        ],
        backButton: () {},
      ),
      body: SafeArea(
        bottom: false,
        child: Column(
          mainAxisSize: .max,
          children: [
            // iamge list
            SizedBox(
              height: 200.h,
              child: Stack(
                children: [
                  widget.car.images.isEmpty
                      ? ClipRRect(
                          borderRadius: .circular(8.r),
                          child: ImageWidget(
                            height: 200.h,
                            width: 0.9.sw,
                            logo: '',
                          ),
                        )
                      : PageView.builder(
                          reverse: true,
                          controller: pageController,
                          itemCount: widget.car.images.length,
                          itemBuilder: (context, index) {
                            final image = widget.car.images[index];
                            return Padding(
                              padding: .all(8.r),
                              child: ClipRRect(
                                borderRadius: .circular(8.r),
                                child: CachedNetworkImageWidget(image: image),
                              ),
                            );
                          },
                        ),
                  if (widget.car.images.isNotEmpty)
                    Padding(
                      padding: .only(bottom: 16.h),
                      child: Align(
                        alignment: .bottomCenter,
                        child: SmoothPageIndicator(
                          controller: pageController,
                          count: widget.car.images.length,
                          effect: ExpandingDotsEffect(
                            dotWidth: 5.w,
                            dotHeight: 4.h,
                            dotColor: theme.primaryColor,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),

            // car details
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    Padding(
                      padding: .all(8.r),
                      child: Column(
                        spacing: 4.h,
                        mainAxisAlignment: .start,
                        crossAxisAlignment: .start,
                        children: [
                          Row(
                            mainAxisAlignment: .spaceBetween,
                            children: [
                              Text(
                                widget.car.title,
                                style: theme.textTheme.titleLarge,
                              ),
                              Column(
                                mainAxisAlignment: .start,
                                crossAxisAlignment: .end,
                                children: [
                                  RichText(
                                    text: TextSpan(
                                      text:
                                          '\$ ${widget.car.pricePerDay.toString()} /',
                                      style: theme.textTheme.bodyLarge
                                          ?.copyWith(fontWeight: .bold),
                                      children: [
                                        TextSpan(
                                          text: ' day',
                                          style: theme.textTheme.bodyLarge
                                              ?.copyWith(fontWeight: .w300),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),

                          Row(
                            crossAxisAlignment: .center,
                            spacing: 4.w,
                            children: [
                              Container(
                                height: 4.h,
                                width: 4.w,
                                decoration: BoxDecoration(
                                  borderRadius: .circular(4.r),
                                  color: widget.car.isAvailable
                                      ? Colors.green
                                      : Colors.grey,
                                ),
                              ),
                              Text(
                                widget.car.isAvailable
                                    ? 'Available'
                                    : 'Unavailable',
                                style: theme.textTheme.titleLarge?.copyWith(
                                  color: widget.car.isAvailable
                                      ? Colors.green
                                      : Colors.grey,
                                ),
                              ),
                            ],
                          ),

                          Text(
                            'Plane a future rental. Available is check for your selected dates. ',
                            style: theme.textTheme.bodySmall,
                          ),

                          GridView.builder(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            gridDelegate:
                                SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: 2,
                                  mainAxisExtent: 48.h,
                                  mainAxisSpacing: 4.h,
                                  crossAxisSpacing: 4.w,
                                ),
                            itemCount: widget.car.features.length,
                            itemBuilder: (context, index) {
                              final features = widget.car.features;
                              final feature = features[index];

                              return CarFeatureCardWidget(
                                feature: feature,
                                showSwitch: false,
                                callback: (CarFeature feature) {},
                              );
                            },
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),

            20.verticalSpace,
          ],
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: .symmetric(horizontal: 16.w),
          child: SizedBox(
            height: 42.h,
            width: 0.9.sw,
            child: SliderButtonWidget(
              label: 'Slide to book',
              confirmedLabel: 'Booking ...',
              onConfirmed: () {
                // call your booking API here
              },
            ),
          ),
        ),
      ),
    );
  }
}
