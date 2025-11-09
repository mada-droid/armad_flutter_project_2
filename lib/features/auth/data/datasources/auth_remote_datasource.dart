import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../core/api/api_constants.dart';
import '../../../../core/errors/exceptions.dart';
import '../../../../core/mock/mock_data_service.dart';
import '../models/user_model.dart';
import '../../domain/entities/user.dart';

abstract class AuthRemoteDataSource {
  Future<UserModel> login(String phoneNumber, String password);
  Future<UserModel> signup(String phoneNumber, String email, String password, String fullName, UserType userType);
  Future<void> logout();
  Future<void> sendOtp(String phoneNumber);
  Future<bool> verifyOtp(String phoneNumber, String otp);
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final Dio dio;
  final bool useMockData = false; // BACKEND INTEGRATION COMPLETE

  AuthRemoteDataSourceImpl({required this.dio});

  @override
  Future<UserModel> login(String phoneNumber, String password) async {
    if (useMockData) {
      // Mock login - find by phone or email
      await Future.delayed(const Duration(seconds: 1)); // Simulate network delay

      final userData = MockDataService.findUser(phoneNumber, password);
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

    // Real API call - Backend expects 'username' field (phone number)
    try {
      final response = await dio.post(
        ApiConstants.login,
        data: {
          'username': phoneNumber, // Backend expects 'username' not 'email'
          'password': password,
        },
      );

      await _saveTokens(response.data['accessToken'], response.data['refreshToken']);

      // Save current user ID
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('current_user_id', response.data['user']['id']);

      return UserModel.fromJson(response.data['user']);
    } catch (e) {
      throw ServerException('Login failed: ${e.toString()}');
    }
  }

  @override
  Future<UserModel> signup(String phoneNumber, String email, String password, String fullName, UserType userType) async {
    if (useMockData) {
      await Future.delayed(const Duration(seconds: 1));

      // Check if phone number exists
      final exists = MockDataService.mockUsers.any((user) => user['phoneNumber'] == phoneNumber);
      if (exists) {
        throw ServerException('Phone number already exists');
      }

      // Create new user
      final newUser = {
        'id': 'user${MockDataService.mockUsers.length + 1}',
        'email': email,
        'password': password,
        'name': fullName,
        'userType': userType.name,
        'phoneNumber': phoneNumber,
        'profileImageUrl': null,
      };

      MockDataService.mockUsers.add(newUser);

      await _saveTokens('mock_access_token_${newUser['id']}', 'mock_refresh_token');

      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('current_user_id', newUser['id'] as String);
      return UserModel.fromJson(newUser);
    }

    // Real API call - Backend expects phoneNumber, fullName, userType
    try {
      final response = await dio.post(
        ApiConstants.signup,
        data: {
          'phoneNumber': phoneNumber,  // Primary identifier
          'password': password,
          'fullName': fullName,         // Backend expects 'fullName' not 'name'
          'userType': userType.name.toUpperCase(),  // Backend expects UPPERCASE (CLIENT, HANDYMAN)
        },
      );

      await _saveTokens(response.data['accessToken'], response.data['refreshToken']);

      // Save current user ID
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('current_user_id', response.data['user']['id']);

      return UserModel.fromJson(response.data['user']);
    } catch (e) {
      throw ServerException('Signup failed: ${e.toString()}');
    }
  }

  @override
  Future<void> sendOtp(String phoneNumber) async {
    try {
      await dio.post(
        '/auth/send-otp',
        data: {'phoneNumber': phoneNumber},
      );
    } catch (e) {
      throw ServerException('Failed to send OTP: ${e.toString()}');
    }
  }

  @override
  Future<bool> verifyOtp(String phoneNumber, String otp) async {
    try {
      final response = await dio.post(
        '/auth/verify-otp',
        data: {
          'phoneNumber': phoneNumber,
          'otp': otp,
        },
      );
      return response.data['verified'] ?? false;
    } catch (e) {
      throw ServerException('Failed to verify OTP: ${e.toString()}');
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