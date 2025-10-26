import '../../domain/entities/user_profile.dart';
import '../../domain/entities/portfolio_item.dart' as portfolio;
import '../../domain/repositories/user_repository.dart';
import '../datasources/user_remote_datasource.dart';
import '../models/user_profile_model.dart';
import '../models/portfolio_item_model.dart';

class UserRepositoryImpl implements UserRepository {
  final UserRemoteDataSource remoteDataSource;

  UserRepositoryImpl({required this.remoteDataSource});

  @override
  Future<UserProfile> getUserProfile(String userId) async {
    return await remoteDataSource.getUserProfile(userId);
  }

  @override
  Future<UserProfile> updateProfile(UserProfile profile) async {
    final profileModel = UserProfileModel(
      id: profile.id,
      email: profile.email,
      name: profile.name,
      phoneNumber: profile.phoneNumber,
      userType: profile.userType,
      profileImageUrl: profile.profileImageUrl,
      bio: profile.bio,
      address: profile.address,
      latitude: profile.latitude,
      longitude: profile.longitude,
      rating: profile.rating,
      completedJobs: profile.completedJobs,
      skills: profile.skills,
      certifications: profile.certifications,
      yearsOfExperience: profile.yearsOfExperience,
      isVerified: profile.isVerified,
      createdAt: profile.createdAt,
    );
    return await remoteDataSource.updateProfile(profileModel);
  }

  @override
  Future<String> uploadProfileImage(String imagePath) async {
    return await remoteDataSource.uploadProfileImage(imagePath);
  }

  @override
  Future<List<portfolio.PortfolioItem>> getPortfolio(String userId) async {
    return await remoteDataSource.getPortfolio(userId);
  }

  @override
  Future<portfolio.PortfolioItem> addPortfolioItem(portfolio.PortfolioItem item) async {
    final itemModel = PortfolioItemModel(
      id: item.id,
      userId: item.userId,
      title: item.title,
      description: item.description,
      imageUrls: item.imageUrls,
      category: item.category,
      completedDate: item.completedDate,
      rating: item.rating,
      clientReview: item.clientReview,
    );
    return await remoteDataSource.addPortfolioItem(itemModel);
  }

  @override
  Future<void> deletePortfolioItem(String itemId) async {
    await remoteDataSource.deletePortfolioItem(itemId);
  }
}