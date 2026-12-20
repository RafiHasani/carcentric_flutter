import 'package:carcentric/core/constants/contants.dart';
import 'package:carcentric/data/place_service.dart';
import 'package:carcentric/presentation/blocs/cubits/app_theme_cubit.dart';
import 'package:carcentric/presentation/blocs/states/app_theme_state.dart';
import 'package:carcentric/presentation/widgets/circular_progress_widget.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_typeahead/flutter_typeahead.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:material_ui/material_ui.dart';

class GoogleMapContainer extends StatefulWidget {
  const GoogleMapContainer(
    this.latLng, {
    super.key,
    required this.setData,
    this.showMyLocation,
  });

  final Function setData;
  final LatLng? latLng;
  final bool? showMyLocation;

  @override
  State<GoogleMapContainer> createState() => _GoogleMapContainerState();
}

class _GoogleMapContainerState extends State<GoogleMapContainer> {
  late GoogleMapController mapController;
  TextEditingController? _searchController;

  String? hint;
  bool initialLoad = true;
  bool isloadingMyLoacation = false;

  late LatLng _center;

  PlaceSuggestion? suggested;

  final Set<Marker> _markers = {};

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    fetchPlace();
  }

  void _onMapCreated(GoogleMapController controller) {
    mapController = controller;
  }

  Future<void> fetchPlace() async {
    setState(() {
      _center = widget.latLng ?? LatLng(34.52813, 69.17233);
      _markers.add(
        Marker(markerId: const MarkerId('primary'), position: _center),
      );
    });
  }

  final polygon = Polygon(
    polygonId: PolygonId('afghanistan_border'),
    points: Constants().getAfghanistanBorderCoordinates().toList(),
    strokeWidth: 2,
    strokeColor: Colors.green,
    fillColor: Colors.green.withAlpha(10),
  );

  Future<void> _goToMyLocation(BuildContext context) async {
    setState(() {
      isloadingMyLoacation = true;
    });

    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied ||
        permission == LocationPermission.deniedForever) {
      await Geolocator.requestPermission();
    }

    permission = await Geolocator.checkPermission();

    LatLng position = _center;

    if (permission == LocationPermission.whileInUse ||
        permission == LocationPermission.always) {
      final myPosition = await Geolocator.getCurrentPosition();

      setState(() {
        position = LatLng(myPosition.latitude, myPosition.longitude);
      });
      mapController.animateCamera(
        CameraUpdate.newLatLng(LatLng(position.latitude, position.longitude)),
      );
    }

    if (Constants().isPointInsidePolygon(
      position,
      Constants().getAfghanistanBorderCoordinates().toList(),
    )) {
      setState(() {
        _markers.removeWhere((element) => element.markerId.value == 'primary');
        _markers.add(
          Marker(markerId: const MarkerId('primary'), position: position),
        );
      });
    }

    setState(() {
      isloadingMyLoacation = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = context.watch<AppThemeCubit>().state.themeData;
    final placeService = context.read<PlaceService>();

    return BlocBuilder<AppThemeCubit, AppThemeDataState>(
      builder: (context, themeStat) {
        return Scaffold(
          body: Stack(
            alignment: Alignment.topCenter,
            children: [
              GoogleMap(
                myLocationEnabled: true,
                myLocationButtonEnabled: false,
                mapType: MapType.normal,
                onMapCreated: _onMapCreated,
                polygons: {polygon},
                markers: _markers,
                initialCameraPosition: CameraPosition(
                  target: _center,
                  zoom: 15.0,
                ),
                minMaxZoomPreference: MinMaxZoomPreference(5, 21),
                zoomControlsEnabled: false,
                onTap: (newPosition) async {
                  if (Constants().isPointInsidePolygon(
                    newPosition,
                    Constants().getAfghanistanBorderCoordinates().toList(),
                  )) {
                    setState(() {
                      _markers.removeWhere(
                        (element) => element.markerId.value == 'primary',
                      );
                      _markers.add(
                        Marker(
                          markerId: const MarkerId('primary'),
                          position: newPosition,
                        ),
                      );
                    });
                  }
                },
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: SafeArea(
                  child: TypeAheadField<PlaceSuggestion>(
                    builder: (context, controller, focusNode) {
                      _searchController = controller;

                      return TextField(
                        focusNode: focusNode,
                        controller: controller,
                        maxLines: 1,
                        decoration: InputDecoration(
                          prefixIcon: Icon(
                            Icons.search_outlined,
                            color: theme.primaryColor,
                          ),
                          hintText: "Search for Car",
                        ),
                      );
                    },
                    hideOnEmpty: true,
                    suggestionsCallback: (String query) async {
                      if (query.isEmpty) {
                        return [];
                      }
                      return await placeService.getSuggestions(query, 'en') ??
                          [];
                    },
                    itemBuilder:
                        (BuildContext context, PlaceSuggestion suggestion) {
                          return GestureDetector(
                            onTap: () async {
                              suggested = suggestion;
                              hint = suggestion.description;
                              if (_searchController != null) {
                                _searchController!.text = "";
                              }

                              Map<String, dynamic>? result = await placeService
                                  .fetchPlaceDetail(suggestion.placeId);

                              if (result != null) {
                                _markers.removeWhere(
                                  (element) =>
                                      element.markerId.value == 'primary',
                                );
                                _markers.add(
                                  Marker(
                                    markerId: const MarkerId('primary'),
                                    position: LatLng(
                                      result['lat'],
                                      result['lng'],
                                    ),
                                  ),
                                );
                                mapController.animateCamera(
                                  CameraUpdate.newCameraPosition(
                                    CameraPosition(
                                      target: LatLng(
                                        result['lat'],
                                        result['lng'],
                                      ),
                                      zoom: 12.0,
                                    ),
                                  ),
                                );

                                Map<String, dynamic>? itemData =
                                    await placeService.fetchLatLngData(
                                      LatLng(result['lat'], result['lng']),
                                      'en',
                                    );

                                widget.setData(itemData);
                              }
                              setState(() {});
                            },
                            child: ListTile(
                              title: Text(suggestion.description),
                            ),
                          );
                        },
                    onSelected: (PlaceSuggestion value) {},
                  ),
                ),
              ),
            ],
          ),
          floatingActionButton: Padding(
            padding: .only(bottom: 80.h),
            child: FloatingActionButton(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadiusGeometry.circular(100),
              ),
              backgroundColor: Colors.white,
              child: isloadingMyLoacation
                  ? CircularProgressWidget()
                  : Icon(Icons.my_location),
              onPressed: () => _goToMyLocation(context),
            ),
          ),
        );
      },
    );
  }
}
