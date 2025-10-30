import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../core/api/api_constants.dart';
import '../../../../core/errors/exceptions.dart';
import '../../../../core/mock/mock_data_service.dart';
import '../models/user_model.dart';
import '../../domain/entities/user.dart';

abstract class AuthRemoteDataSource {
  Future<UserModel> login(String email, String password);
  Future<UserModel> signup(String email, String password, String name, UserType userType);
  Future<void> logout();
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final Dio dio;
  final bool useMockData = true; // SET TO FALSE WHEN BACKEND IS READY

  AuthRemoteDataSourceImpl({required this.dio});

  @override
  Future<UserModel> login(String email, String password) async {
    if (useMockData) {
      // Mock login
      await Future.delayed(const Duration(seconds: 1)); // Simulate network delay
      
      final userData = MockDataService.findUser(email, password);
      if (userData == null) {
        throw ServerException('Invalid credentials');
      }

      // Save mock token
      await _saveTokens('mock_access_token_${userData['id']}', 'mock_refresh_token');
      
      // Save current user ID
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('current_user_id', userData['id']);

      return UserModel.fromJson(userData);
    }

    // Real API call
    try {
      final response = await dio.post(
        ApiConstants.login,
        data: {'email': email, 'password': password},
      );
      
      await _saveTokens(response.data['accessToken'], response.data['refreshToken']);
      return UserModel.fromJson(response.data['user']);
    } catch (e) {
      throw ServerException('Login failed: ${e.toString()}');
    }
  }

  @override
  Future<UserModel> signup(String email, String password, String name, UserType userType) async {
    if (useMockData) {
      await Future.delayed(const Duration(seconds: 1));
      
      // Check if email exists
      final exists = MockDataService.mockUsers.any((user) => user['email'] == email);
      if (exists) {
        throw ServerException('Email already exists');
      }

      // Create new user
      final newUser = {
        'id': 'user${MockDataService.mockUsers.length + 1}',
        'email': email,
        'password': password,
        'name': name,
        'userType': userType.name,
        'phoneNumber': null,
        'profileImageUrl': null,
      };

      MockDataService.mockUsers.add(newUser);
      
      await _saveTokens('mock_access_token_${newUser['id']}', 'mock_refresh_token');
      
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('current_user_id', newUser['id'] as String);
      return UserModel.fromJson(newUser);
    }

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
    await _clearTokens();
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('current_user_id');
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