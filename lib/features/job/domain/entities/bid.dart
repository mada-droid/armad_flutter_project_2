class Bid {
  final String id;
  final String jobId;
  final String handymanId;
  final String handymanName;
  final String? handymanImage;
  final double proposedPrice;
  final String message;
  final BidStatus status;
  final DateTime createdAt;
  final double? rating;
  final int? completedJobs;

  Bid({
    required this.id,
    required this.jobId,
    required this.handymanId,
    required this.handymanName,
    this.handymanImage,
    required this.proposedPrice,
    required this.message,
    required this.status,
    required this.createdAt,
    this.rating,
    this.completedJobs,
  });
}

enum BidStatus { pending, accepted, rejected, withdrawn }
