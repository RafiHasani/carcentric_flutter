import 'package:carcentric/presentation/widgets/google_map_container.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class MapPage extends ConsumerStatefulWidget {
  static const String path = '/mappage';

  const MapPage({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _MapPageState();
}

class _MapPageState extends ConsumerState<MapPage> {
  bool showMylocation = false;
  LatLng? latLng;
  LatLng? selectedLocation;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GoogleMapContainer(
        showMyLocation: showMylocation,
        latLng,
        setData: (Map<String, dynamic>? locationData) {
          //
          if (locationData != null) {
            selectedLocation = LatLng(locationData['lat'], locationData['lng']);
          }
        },
      ),
    );
  }
}
