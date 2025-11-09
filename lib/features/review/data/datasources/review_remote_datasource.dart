import 'package:dio/dio.dart';
import '../../../../core/api/api_constants.dart';
import '../models/review_model.dart';

abstract class ReviewRemoteDataSource {
  Future<void> submitReview(ReviewModel review);
  Future<List<ReviewModel>> getReviews(String userId);
}

class ReviewRemoteDataSourceImpl implements ReviewRemoteDataSource {
  final Dio dio;

  ReviewRemoteDataSourceImpl({required this.dio});

  @override
  Future<void> submitReview(ReviewModel review) async {
    // Backend uses /ratings endpoint instead of /reviews
    await dio.post(ApiConstants.submitRating, data: review.toJson());
  }

  @override
  Future<List<ReviewModel>> getReviews(String userId) async {
    // Backend uses /ratings endpoint instead of /reviews
    final response = await dio.get('${ApiConstants.ratings}?userId=$userId');
    return (response.data as List)
        .map((json) => ReviewModel.fromJson(json))
        .toList();
  }
}
