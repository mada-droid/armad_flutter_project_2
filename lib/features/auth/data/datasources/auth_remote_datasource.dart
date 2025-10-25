import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../core/api/api_constants.dart';
import '../../../../core/errors/exceptions.dart';
import '../models/user_model.dart';
import '../../domain/entities/user.dart';

abstract class AuthRemoteDataSource {
  Future<UserModel> login(String email, String password);
  Future<UserModel> signup(String email, String password, String name, UserType userType);
  Future<void> logout();
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final Dio dio;

  AuthRemoteDataSourceImpl({required this.dio});

  @override
  Future<UserModel> login(String email, String password) async {
    try {
      final response = await dio.post(
        ApiConstants.login,
        data: {'email': email, 'password': password},
      );
      
      // Save tokens
      await _saveTokens(response.data['accessToken'], response.data['refreshToken']);
      
      return UserModel.fromJson(response.data['user']);
    } catch (e) {
      throw ServerException('Login failed: ${e.toString()}');
    }
  }

  @override
  Future<UserModel> signup(String email, String password, String name, UserType userType) async {
    try {
      final response = await dio.post(
        ApiConstants.signup,
        data: {
          'email': email,
          'password': password,
          'name': name,
          'userType': userType.name,
        },
      );
      
      await _saveTokens(response.data['accessToken'], response.data['refreshToken']);
      
      return UserModel.fromJson(response.data['user']);
    } catch (e) {
      throw ServerException('Signup failed: ${e.toString()}');
    }
  }

  @override
  Future<void> logout() async {
    try {
      await dio.post(ApiConstants.logout);
      await _clearTokens();
    } catch (e) {
      throw ServerException('Logout failed: ${e.toString()}');
    }
  }

  Future<void> _saveTokens(String accessToken, String refreshToken) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('access_token', accessToken);
    await prefs.setString('refresh_token', refreshToken);
  }

  Future<void> _clearTokens() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('access_token');
    await prefs.remove('refresh_token');
  }
}