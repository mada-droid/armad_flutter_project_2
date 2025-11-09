import '../entities/user.dart';
import '../repositories/auth_repository.dart';

class SignupUseCase {
  final AuthRepository repository;

  SignupUseCase({required this.repository});

  Future<User> call(String phoneNumber, String email, String password, String fullName, UserType userType) async {
    return await repository.signup(phoneNumber, email, password, fullName, userType);
  }
}
