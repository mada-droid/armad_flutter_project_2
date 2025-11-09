import '../repositories/auth_repository.dart';

class SendOtpUseCase {
  final AuthRepository repository;

  SendOtpUseCase({required this.repository});

  Future<void> call(String phoneNumber) async {
    return await repository.sendOtp(phoneNumber);
  }
}
