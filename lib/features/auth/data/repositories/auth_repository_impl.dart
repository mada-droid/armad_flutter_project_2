import 'package:shared_preferences/shared_preferences.dart';
import '../../domain/entities/user.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_remote_datasource.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;

  AuthRepositoryImpl({required this.remoteDataSource});

  @override
  Future<User> login(String phoneNumber, String password) async {
    return await remoteDataSource.login(phoneNumber, password);
  }

  @override
  Future<User> signup(String phoneNumber, String email, String password, String fullName, UserType userType) async {
    return await remoteDataSource.signup(phoneNumber, email, password, fullName, userType);
  }

  @override
  Future<void> logout() async {
    await remoteDataSource.logout();
  }

  @override
  Future<User?> getCurrentUser() async {
    // TODO: Implement get current user from token
    return null;
  }

  @override
  Future<bool> isLoggedIn() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('access_token') != null;
  }

  @override
  Future<void> sendOtp(String phoneNumber) async {
    return await remoteDataSource.sendOtp(phoneNumber);
  }

  @override
  Future<bool> verifyOtp(String phoneNumber, String otp) async {
    return await remoteDataSource.verifyOtp(phoneNumber, otp);
  }
}