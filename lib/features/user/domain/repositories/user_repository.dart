import '../entities/user_profile.dart';
import '../entities/portfolio_item.dart' as portfolio;

abstract class UserRepository {
  Future<UserProfile> getUserProfile(String userId);
  Future<UserProfile> updateProfile(UserProfile profile);
  Future<String> uploadProfileImage(String imagePath);
  Future<List<portfolio.PortfolioItem>> getPortfolio(String userId);
  Future<portfolio.PortfolioItem> addPortfolioItem(portfolio.PortfolioItem item);
  Future<void> deletePortfolioItem(String itemId);
}
