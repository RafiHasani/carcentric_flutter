import 'package:carcentric/presentation/widgets/google_map_container.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:material_ui/material_ui.dart';

class MapPage extends StatefulWidget {
  static const String path = '/mappage';

  const MapPage({super.key});

  @override
  State<MapPage> createState() => _MapPageState();
}

class _MapPageState extends State<MapPage> {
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
          if (locationData != null) {
            setState(() {
              selectedLocation = LatLng(
                locationData['lat'],
                locationData['lng'],
              );
            });
          }
        },
      ),
    );
  }
}
