class Review {
  final String id;
  final String reviewerId;
  final String reviewedUserId;
  final String jobId;
  final double rating;
  final String comment;
  final DateTime createdAt;

  Review({
    required this.id,
    required this.reviewerId,
    required this.reviewedUserId,
    required this.jobId,
    required this.rating,
    required this.comment,
    required this.createdAt,
  });
}
