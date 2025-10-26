import '../repositories/user_repository.dart';

class UploadProfileImageUseCase {
  final UserRepository repository;

  UploadProfileImageUseCase({required this.repository});

  Future<String> call(String imagePath) async {
    return await repository.uploadProfileImage(imagePath);
  }
}