import '../entities/nearby_handyman.dart';
import '../repositories/location_repository.dart';

class GetNearbyHandymenUseCase {
  final LocationRepository repository;

  GetNearbyHandymenUseCase({required this.repository});

  Future<List<NearbyHandyman>> call(
    double latitude,
    double longitude,
    double radiusKm,
  ) async {
    return await repository.getNearbyHandymen(latitude, longitude, radiusKm);
  }
}