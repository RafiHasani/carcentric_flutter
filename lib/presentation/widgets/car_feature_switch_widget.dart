import 'package:carcentric/core/constants/enums.dart';
import 'package:carcentric/presentation/pages/car_feature_card_widget.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class CarFeatureSwitchWidget extends StatefulWidget {
  const CarFeatureSwitchWidget({super.key, required this.callback});
  final Function(List<CarFeature> features) callback;

  @override
  State<CarFeatureSwitchWidget> createState() => _CarFeatureSwitchWidgetState();
}

class _CarFeatureSwitchWidgetState extends State<CarFeatureSwitchWidget> {
  final List<CarFeature> selectedFeatures = [];

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisExtent: 64.h,
        mainAxisSpacing: 4.h,
        crossAxisSpacing: 4.w,
      ),
      itemCount: CarFeature.values.length,
      itemBuilder: (context, index) {
        final features = CarFeature.values;
        final feature = features[index];
        return CarFeatureCardWidget(
          feature: feature,
          callback: (CarFeature feature) {
            if (selectedFeatures.contains(feature)) {
              selectedFeatures.remove(feature);
            } else {
              selectedFeatures.add(feature);
            }
            widget.callback(selectedFeatures);
          },
        );
      },
    );
  }
}
