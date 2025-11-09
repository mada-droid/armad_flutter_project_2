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
      reviewerName: json['reviewerName'] ?? json['reviewer']?['name'] ?? '',
      reviewerImage: json['reviewerImage'] ?? json['reviewer']?['profileImageUrl'],
      // Backend uses revieweeId instead of reviewedId
      reviewedId: json['revieweeId'] ?? json['reviewedId'] ?? '',
      reviewedName: json['reviewedName'] ?? json['reviewee']?['name'] ?? '',
      // Backend uses overallRating instead of rating
      rating: (json['overallRating'] ?? json['rating'])?.toDouble() ?? 0.0,
      comment: json['comment'] ?? '',
      categories: json['categories'] != null
          ? List<String>.from(json['categories'])
          : [],
      // Map individual rating fields from backend to categoryRatings
      categoryRatings: {
        'quality': json['qualityRating']?.toDouble() ?? 0.0,
        'communication': json['communicationRating']?.toDouble() ?? 0.0,
        'professionalism': json['professionalismRating']?.toDouble() ?? 0.0,
        'timeliness': json['timelinessRating']?.toDouble() ?? 0.0,
        'value': json['valueRating']?.toDouble() ?? 0.0,
      },
      createdAt: DateTime.parse(json['createdAt']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'jobId': jobId,
      'reviewerId': reviewerId,
      // Backend expects revieweeId instead of reviewedId
      'revieweeId': reviewedId,
      // Backend expects reviewerType (CLIENT or HANDYMAN)
      'reviewerType': 'CLIENT', // TODO: Determine based on user type
      // Backend expects overallRating instead of rating
      'overallRating': rating,
      // Map categoryRatings to individual fields for backend
      'qualityRating': categoryRatings?['quality'],
      'communicationRating': categoryRatings?['communication'],
      'professionalismRating': categoryRatings?['professionalism'],
      'timelinessRating': categoryRatings?['timeliness'],
      'valueRating': categoryRatings?['value'],
      'comment': comment,
    };
  }
}