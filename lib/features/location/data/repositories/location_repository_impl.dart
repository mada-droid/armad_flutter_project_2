import '../../domain/entities/location.dart';
import '../../domain/entities/nearby_handyman.dart';
import '../../domain/repositories/location_repository.dart';
import '../datasources/location_datasource.dart';

class LocationRepositoryImpl implements LocationRepository {
  final LocationDataSource dataSource;

  LocationRepositoryImpl({required this.dataSource});

  @override
  Future<UserLocation> getCurrentLocation() async {
    return await dataSource.getCurrentLocation();
  }

  @override
  Future<void> updateUserLocation(double lat, double lng) async {
    await dataSource.updateUserLocation(lat, lng);
  }

  @override
  Future<List<NearbyHandyman>> getNearbyHandymen(
    double lat,
    double lng,
    double radiusKm,
  ) async {
    return await dataSource.getNearbyHandymen(lat, lng, radiusKm);
  }
}