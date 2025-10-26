import '../entities/review.dart';
import '../repositories/review_repository.dart';

class SubmitReviewUseCase {
  final ReviewRepository repository;

  SubmitReviewUseCase({required this.repository});

  Future<void> call(Review review) async {
    await repository.submitReview(review);
  }
}