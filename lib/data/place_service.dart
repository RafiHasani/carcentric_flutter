import 'dart:convert';
import 'package:carcentric/core/constants/contants.dart';
import 'package:carcentric/core/network/dio_provider.dart';
import 'package:carcentric/core/network/dio_service.dart';
import 'package:dio/dio.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

final placeServiceProvider = Provider<PlaceService>((ref) {
  final dio = ref.read(dioServiceProvider);
  return PlaceService(dio: dio);
});

class PlaceService {
  DioService dio;

  PlaceService({required this.dio});

  Future<List<PlaceSuggestion>?> getSuggestions(
    String query,
    String language,
  ) async {
    try {
      final response = await dio.get(
        'https://maps.googleapis.com/maps/api/place/autocomplete/json',
        queryParameters: {
          'input': query,
          'language': language,
          'components': 'country:AF',
          'key': Constants().getGoogleMapAPIKey,
        },
      );

      var json = response.data;
      if (json['status'] == 'OK') {
        return (json['predictions'] as List)
            .map(
              (item) => PlaceSuggestion(item['place_id'], item['description']),
            )
            .toList();
      }
    } on DioException catch (e) {
      print('Fetch place detail error: ${e.message}');
      print('Response: ${e.response?.data}');
      return null;
    }
  }

  Future<Map<String, dynamic>?> fetchPlaceDetail(String placeId) async {
    try {
      final response = await dio.get(
        'https://maps.googleapis.com/maps/api/place/details/json',
        queryParameters: {
          'fields': 'formatted_address,geometry',
          'language': 'fa',
          'region': 'af',
          'place_id': placeId,
          'key': Constants().getGoogleMapAPIKey,
        },
      );

      final data = response.data;

      if (data['status'] == 'OK') {
        return {
          'address': data['result']['formatted_address'],
          'lat': data['result']['geometry']['location']['lat'],
          'lng': data['result']['geometry']['location']['lng'],
        };
      }

      return null;
    } on DioException catch (e) {
      print('Fetch place detail error: ${e.message}');
      print('Response: ${e.response?.data}');
      return null;
    }
  }

  Future<Map<String, dynamic>?> fetchLatLngData(
    LatLng location,
    String language,
  ) async {
    try {
      final response = await dio.get(
        'https://maps.googleapis.com/maps/api/geocode/json',
        queryParameters: {
          'latlng': '${location.latitude},${location.longitude}',
          'key': Constants().getGoogleMapAPIKey,
          'language': language,
        },
      );

      final data = response.data;

      if (data['status'] == 'OK') {
        final result = data['results'][0];

        return {
          'address': result['formatted_address'],
          'placeId': result['place_id'],
          'lat': result['geometry']['location']['lat'],
          'lng': result['geometry']['location']['lng'],
        };
      }

      return null;
    } on DioException catch (e) {
      print('Geocoding error: ${e.message}');
      print('Response: ${e.response?.data}');
      return null;
    }
  }
}

class PlaceSuggestion {
  final String placeId;
  final String description;

  PlaceSuggestion(this.placeId, this.description);
}
