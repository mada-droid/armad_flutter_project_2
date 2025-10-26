import '../entities/location.dart';
import '../repositories/location_repository.dart';

class GetCurrentLocationUseCase {
  final LocationRepository repository;

  GetCurrentLocationUseCase({required this.repository});

  Future<UserLocation> call() async {
    return await repository.getCurrentLocation();
  }
}