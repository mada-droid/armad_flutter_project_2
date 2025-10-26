import '../entities/review.dart';
import '../repositories/review_repository.dart';

class GetReviewsUseCase {
  final ReviewRepository repository;

  GetReviewsUseCase({required this.repository});

  Future<List<Review>> call(String userId) async {
    return await repository.getReviews(userId);
  }
}