class Job {
  final String id;
  final String title;
  final String description;
  final double initialPrice;
  final JobStatus status;
  final String userId;
  final String? category;
  final DateTime createdAt;
  final DateTime? scheduledDate;
  final List<String>? images;
  final String? location;

  Job({
    required this.id,
    required this.title,
    required this.description,
    required this.initialPrice,
    required this.status,
    required this.userId,
    this.category,
    required this.createdAt,
    this.scheduledDate,
    this.images,
    this.location,
  });
}

enum JobStatus { pending, auction, accepted, inProgress, completed, cancelled }