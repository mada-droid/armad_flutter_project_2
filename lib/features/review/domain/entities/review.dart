class Review {
  final String id;
  final String jobId;
  final String reviewerId;
  final String reviewerName;
  final String? reviewerImage;
  final String reviewedId;
  final String reviewedName;
  final double rating;
  final String comment;
  final List<String> categories;
  final Map<String, double>? categoryRatings;
  final DateTime createdAt;

  Review({
    required this.id,
    required this.jobId,
    required this.reviewerId,
    required this.reviewerName,
    this.reviewerImage,
    required this.reviewedId,
    required this.reviewedName,
    required this.rating,
    required this.comment,
    this.categories = const [],
    this.categoryRatings,
    required this.createdAt,
  });
}
