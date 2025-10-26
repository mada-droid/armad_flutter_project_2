import 'package:dio/dio.dart';
import '../../../../core/api/api_constants.dart';
import '../models/user_profile_model.dart';
import '../models/portfolio_item_model.dart';

abstract class UserRemoteDataSource {
  Future<UserProfileModel> getUserProfile(String userId);
  Future<UserProfileModel> updateProfile(UserProfileModel profile);
  Future<String> uploadProfileImage(String imagePath);
  Future<List<PortfolioItemModel>> getPortfolio(String userId);
  Future<PortfolioItemModel> addPortfolioItem(PortfolioItemModel item);
  Future<void> deletePortfolioItem(String itemId);
}

class UserRemoteDataSourceImpl implements UserRemoteDataSource {
  final Dio dio;

  UserRemoteDataSourceImpl({required this.dio});

  @override
  Future<UserProfileModel> getUserProfile(String userId) async {
    final response = await dio.get('${ApiConstants.userProfile}/$userId');
    return UserProfileModel.fromJson(response.data);
  }

  @override
  Future<UserProfileModel> updateProfile(UserProfileModel profile) async {
    final response = await dio.put(
      ApiConstants.updateProfile,
      data: profile.toJson(),
    );
    return UserProfileModel.fromJson(response.data);
  }

  @override
  Future<String> uploadProfileImage(String imagePath) async {
    final formData = FormData.fromMap({
      'image': await MultipartFile.fromFile(imagePath),
    });

    final response = await dio.post(
      '${ApiConstants.userProfile}/upload-photo',
      data: formData,
    );

    return response.data['url'];
  }

  @override
  Future<List<PortfolioItemModel>> getPortfolio(String userId) async {
    final response = await dio.get('${ApiConstants.userProfile}/$userId/portfolio');
    return (response.data as List)
        .map((json) => PortfolioItemModel.fromJson(json))
        .toList();
  }

  @override
  Future<PortfolioItemModel> addPortfolioItem(PortfolioItemModel item) async {
    final response = await dio.post(
      '${ApiConstants.userProfile}/portfolio',
      data: item.toJson(),
    );
    return PortfolioItemModel.fromJson(response.data);
  }

  @override
  Future<void> deletePortfolioItem(String itemId) async {
    await dio.delete('${ApiConstants.userProfile}/portfolio/$itemId');
  }
}