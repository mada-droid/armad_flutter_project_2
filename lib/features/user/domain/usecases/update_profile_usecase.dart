import '../entities/user_profile.dart';
import '../repositories/user_repository.dart';

class UpdateProfileUseCase {
  final UserRepository repository;

  UpdateProfileUseCase({required this.repository});

  Future<UserProfile> call(UserProfile profile) async {
    return await repository.updateProfile(profile);
  }
}