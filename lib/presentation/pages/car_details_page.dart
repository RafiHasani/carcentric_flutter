import 'package:carcentric/core/constants/enums.dart';
import 'package:carcentric/core/models/car_model.dart';
import 'package:carcentric/presentation/blocs/cubits/app_theme_cubit.dart';
import 'package:carcentric/presentation/widgets/cache_network_image_widget.dart';
import 'package:carcentric/presentation/widgets/custom_appbar_widget.dart';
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

class _CarDetailItem {
  const _CarDetailItem({required this.label, required this.value});

  final String label;
  final String value;
}

class _CarDetailsPageState extends State<CarDetailsPage> {
  @override
  Widget build(BuildContext context) {
    final theme = context.watch<AppThemeCubit>().state.themeData;

    final carType = CarType.values.firstWhere(
      (type) => type.value == widget.car.type,
      orElse: () => CarType.sedan,
    );

    final carDetails = <_CarDetailItem>[
      _CarDetailItem(label: 'Brand', value: widget.car.brand),
      _CarDetailItem(label: 'Model', value: widget.car.model),
      _CarDetailItem(label: 'Year', value: widget.car.year.toString()),
      _CarDetailItem(label: 'Type', value: carType.label),
      _CarDetailItem(
        label: 'Price per day',
        value: '\$ ${widget.car.pricePerDay.toStringAsFixed(0)}',
      ),
      _CarDetailItem(
        label: 'Availability',
        value: widget.car.isAvailable ? 'Available' : 'Unavailable',
      ),
    ];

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
        child: SingleChildScrollView(
          child: Column(
            children: [
              // iamge list
              SizedBox(
                height: 200.h,
                child: Stack(
                  children: [
                    PageView.builder(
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
              SingleChildScrollView(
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
                        ],
                      ),
                    ),

                    GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        mainAxisExtent: 72.h,
                        mainAxisSpacing: 4.h,
                        crossAxisSpacing: 4.w,
                      ),
                      itemCount: carDetails.length,
                      itemBuilder: (context, index) {
                        final detail = carDetails[index];

                        return Container(
                          decoration: BoxDecoration(
                            color: theme.colorScheme.primaryContainer,
                            borderRadius: .circular(8.r),
                          ),
                          padding: .all(8.r),
                          child: Column(
                            crossAxisAlignment: .start,
                            mainAxisAlignment: .center,
                            spacing: 4.h,
                            children: [
                              Text(
                                detail.label,
                                style: theme.textTheme.bodySmall?.copyWith(
                                  fontWeight: .w200,
                                  color: theme.colorScheme.onSurfaceVariant,
                                ),
                              ),

                              Text(
                                detail.value,
                                overflow: .ellipsis,
                                style: theme.textTheme.bodyMedium?.copyWith(
                                  fontWeight: .w600,
                                  color: theme.colorScheme.onSurface,
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),

              20.verticalSpace,
            ],
          ),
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
