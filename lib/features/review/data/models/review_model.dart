import '../../domain/entities/review.dart';

class ReviewModel extends Review {
  ReviewModel({
    required String id,
    required String jobId,
    required String reviewerId,
    required String reviewerName,
    String? reviewerImage,
    required String reviewedId,
    required String reviewedName,
    required double rating,
    required String comment,
    List<String> categories = const [],
    Map<String, double>? categoryRatings,
    required DateTime createdAt,
  }) : super(
          id: id,
          jobId: jobId,
          reviewerId: reviewerId,
          reviewerName: reviewerName,
          reviewerImage: reviewerImage,
          reviewedId: reviewedId,
          reviewedName: reviewedName,
          rating: rating,
          comment: comment,
          categories: categories,
          categoryRatings: categoryRatings,
          createdAt: createdAt,
        );

  factory ReviewModel.fromJson(Map<String, dynamic> json) {
    return ReviewModel(
      id: json['id'],
      jobId: json['jobId'],
      reviewerId: json['reviewerId'],
      reviewerName: json['reviewerName'],
      reviewerImage: json['reviewerImage'],
      reviewedId: json['reviewedId'],
      reviewedName: json['reviewedName'],
      rating: json['rating'].toDouble(),
      comment: json['comment'],
      categories: json['categories'] != null
          ? List<String>.from(json['categories'])
          : [],
      categoryRatings: json['categoryRatings'] != null
          ? Map<String, double>.from(json['categoryRatings'])
          : null,
      createdAt: DateTime.parse(json['createdAt']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'jobId': jobId,
      'reviewerId': reviewerId,
      'reviewerName': reviewerName,
      'reviewerImage': reviewerImage,
      'reviewedId': reviewedId,
      'reviewedName': reviewedName,
      'rating': rating,
      'comment': comment,
      'categories': categories,
      'categoryRatings': categoryRatings,
      'createdAt': createdAt.toIso8601String(),
    };
  }
}