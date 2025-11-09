import '../entities/user.dart';

abstract class AuthRepository {
  Future<User> login(String phoneNumber, String password);
  Future<User> signup(String phoneNumber, String email, String password, String fullName, UserType userType);
  Future<void> logout();
  Future<User?> getCurrentUser();
  Future<bool> isLoggedIn();
  Future<void> sendOtp(String phoneNumber);
  Future<bool> verifyOtp(String phoneNumber, String otp);
}