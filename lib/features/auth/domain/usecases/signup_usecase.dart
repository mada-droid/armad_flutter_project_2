import '../entities/user.dart';
import '../repositories/auth_repository.dart';

class SignupUseCase {
  final AuthRepository repository;

  SignupUseCase({required this.repository});

  Future<User> call(String email, String password, String name, UserType userType) async {
    return await repository.signup(email, password, name, userType);
  }
}
