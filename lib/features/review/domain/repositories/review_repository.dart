import '../entities/review.dart';

abstract class ReviewRepository {
  Future<void> submitReview(Review review);
  Future<List<Review>> getReviews(String userId);
}