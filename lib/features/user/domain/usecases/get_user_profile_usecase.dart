import '../entities/user_profile.dart';
import '../repositories/user_repository.dart';

class GetUserProfileUseCase {
  final UserRepository repository;

  GetUserProfileUseCase({required this.repository});

  Future<UserProfile> call(String userId) async {
    return await repository.getUserProfile(userId);
  }
}
