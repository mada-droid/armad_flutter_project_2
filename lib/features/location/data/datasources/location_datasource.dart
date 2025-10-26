import 'package:geolocator/geolocator.dart';
import '../../domain/entities/location.dart';
import '../../domain/entities/nearby_handyman.dart';

/// Abstract data source
abstract class LocationDataSource {
  Future<UserLocation> getCurrentLocation();
  Future<List<NearbyHandyman>> getNearbyHandymen(
    double latitude,
    double longitude, double radiusKm,
  );

  Future<void> updateUserLocation(double lat, double lng) async {}
}

/// Implementation that interacts with actual location services / API
class LocationDataSourceImpl implements LocationDataSource {
  @override
  Future<UserLocation> getCurrentLocation() async {
    final position = await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high,
    );

    return UserLocation(
      latitude: position.latitude,
      longitude: position.longitude,
      timestamp: DateTime.now(),
    );
  }

  
  @override
  Future<List<NearbyHandyman>> getNearbyHandymen(
    double latitude,
    double longitude, [
    double radius = 5.0,
  ]) async {
    // TODO: Replace with your backend API call
    print('Fetching handymen near ($latitude, $longitude) within $radius km...');
    
    return [
      NearbyHandyman(
        id: '1',
        name: 'Ahmed the Electrician',
        profileImage: null,
        rating: 4.8,
        completedJobs: 112,
        distance: 1.4,
        latitude: latitude + 0.002,
        longitude: longitude + 0.003,
        skills: ['Electrical', 'Maintenance'],
      ),
      NearbyHandyman(
        id: '2',
        name: 'Khaled the Plumber',
        profileImage: null,
        rating: 4.5,
        completedJobs: 95,
        distance: 2.0,
        latitude: latitude - 0.001,
        longitude: longitude - 0.002,
        skills: ['Plumbing', 'Repair'],
      ),
    ];
  }

  @override
  Future<void> updateUserLocation(double lat, double lng) {
    // TODO: implement updateUserLocation
    throw UnimplementedError();
  }
}
