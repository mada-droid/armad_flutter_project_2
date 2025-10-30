import '../../domain/entities/review.dart';
import '../../domain/repositories/review_repository.dart';
import '../datasources/review_remote_datasource.dart';
import '../models/review_model.dart';

class ReviewRepositoryImpl implements ReviewRepository {
  final ReviewRemoteDataSource remoteDataSource;

  ReviewRepositoryImpl({required this.remoteDataSource});

  @override
  Future<void> submitReview(Review review) async {
    final reviewModel = ReviewModel(
      id: review.id,
      jobId: review.jobId,
      reviewerId: review.reviewerId,
      reviewerName: review.reviewerName,
      reviewerImage: review.reviewerImage,
      reviewedId: review.reviewedId,
      reviewedName: review.reviewedName,
      rating: review.rating,
      comment: review.comment,
      categories: review.categories,
      categoryRatings: review.categoryRatings,
      createdAt: review.createdAt,
    );
    await remoteDataSource.submitReview(reviewModel);
  }

  @override
  Future<List<Review>> getReviews(String userId) async {
    return await remoteDataSource.getReviews(userId);
  }
}
