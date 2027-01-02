import 'package:carcentric/core/constants/enums.dart';
import 'package:carcentric/presentation/blocs/cubits/app_theme_cubit.dart';
import 'package:carcentric/presentation/blocs/states/app_theme_state.dart';
import 'package:carcentric/presentation/widgets/image_widget.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class CarFeatureCardWidget extends StatefulWidget {
  const CarFeatureCardWidget({
    super.key,
    required this.feature,
    required this.callback,
  });

  final CarFeature feature;
  final Function(CarFeature feature) callback;

  @override
  State<CarFeatureCardWidget> createState() => _CarFeatureCardWidgetState();
}

class _CarFeatureCardWidgetState extends State<CarFeatureCardWidget> {
  bool currentValue = false;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AppThemeCubit, AppThemeDataState>(
      builder: (context, appThemState) {
        final theme = appThemState.themeData;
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
              Row(
                mainAxisAlignment: .spaceBetween,
                children: [
                  ImageWidget(
                    logo: widget.feature.assetPath,
                    color: theme.iconTheme.color,
                  ),

                  Row(
                    mainAxisAlignment: .end,
                    children: [
                      SizedBox(
                        height: 28.h,
                        child: Switch.adaptive(
                          value: currentValue,
                          onChanged: (val) {
                            setState(() {
                              currentValue = val;
                            });
                            widget.callback(widget.feature);
                          },
                        ),
                      ),
                    ],
                  ),
                ],
              ),

              Text(widget.feature.title, style: theme.textTheme.bodySmall),
            ],
          ),
        );
      },
    );
  }
}
