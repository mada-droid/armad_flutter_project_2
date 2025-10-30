import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';
import 'package:dio/dio.dart';
import '../../../../core/api/api_constants.dart';
import '../models/nearby_handyman_model.dart';
import '../../domain/entities/location.dart';
import 'package:geocoding/geocoding.dart';


abstract class LocationDataSource {
  Future<UserLocation> getCurrentLocation();
  Future<String> getAddressFromCoordinates(double lat, double lng);
  Future<bool> requestLocationPermission();
  Future<void> updateUserLocation(double lat, double lng);
  Future<List<NearbyHandymanModel>> getNearbyHandymen(
    double lat,
    double lng,
    double radiusKm,
  );
}

class LocationDataSourceImpl implements LocationDataSource {
  final Dio client; // CHANGED FROM 'dio' to 'client'

  LocationDataSourceImpl({required this.client});

  @override
  Future<UserLocation> getCurrentLocation() async {
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      throw Exception('Location services are disabled');
    }

    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        throw Exception('Location permission denied');
      }
    }

    if (permission == LocationPermission.deniedForever) {
      throw Exception('Location permissions are permanently denied');
    }

    final position = await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high,
    );

    final address = await getAddressFromCoordinates(
      position.latitude,
      position.longitude,
    );

    return UserLocation(
      latitude: position.latitude,
      longitude: position.longitude,
      address: address,
      timestamp: DateTime.now(),
    );
  }

  @override
  Future<String> getAddressFromCoordinates(double lat, double lng) async {
    try {
      List<Placemark> placemarks = await placemarkFromCoordinates(lat, lng);
      if (placemarks.isNotEmpty) {
        final place = placemarks.first;
        return '${place.street}, ${place.locality}, ${place.country}';
      }
      return 'Unknown location';
    } catch (e) {
      return 'Unable to get address';
    }
  }

  @override
  Future<bool> requestLocationPermission() async {
    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }
    return permission != LocationPermission.denied &&
        permission != LocationPermission.deniedForever;
  }

  @override
  Future<void> updateUserLocation(double lat, double lng) async {
    await client.post(
      ApiConstants.updateLocation,
      data: {
        'latitude': lat,
        'longitude': lng,
        'timestamp': DateTime.now().toIso8601String(),
      },
    );
  }

  @override
  Future<List<NearbyHandymanModel>> getNearbyHandymen(
    double lat,
    double lng,
    double radiusKm,
  ) async {
    final response = await client.get(
      ApiConstants.nearbyHandymen,
      queryParameters: {
        'latitude': lat,
        'longitude': lng,
        'radius': radiusKm,
      },
    );

    return (response.data as List)
        .map((json) => NearbyHandymanModel.fromJson(json))
        .toList();
  }
}