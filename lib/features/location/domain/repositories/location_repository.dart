import '../entities/location.dart';
import '../entities/nearby_handyman.dart';

abstract class LocationRepository {
  Future<UserLocation> getCurrentLocation();
  Future<void> updateUserLocation(double lat, double lng);
  Future<List<NearbyHandyman>> getNearbyHandymen(
    double lat,
    double lng,
    double radiusKm,
  );
}
