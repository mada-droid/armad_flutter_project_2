import '../../domain/entities/bid.dart';

class BidModel extends Bid {
  BidModel({
    required String id,
    required String jobId,
    required String handymanId,
    required String handymanName,
    String? handymanImage,
    required double proposedPrice,
    required String message,
    required BidStatus status,
    required DateTime createdAt,
    double? rating,
    int? completedJobs,
  }) : super(
          id: id,
          jobId: jobId,
          handymanId: handymanId,
          handymanName: handymanName,
          handymanImage: handymanImage,
          proposedPrice: proposedPrice,
          message: message,
          status: status,
          createdAt: createdAt,
          rating: rating,
          completedJobs: completedJobs,
        );

  factory BidModel.fromJson(Map<String, dynamic> json) {
    return BidModel(
      id: json['id'],
      jobId: json['jobId'],
      handymanId: json['handymanId'],
      // Handyman name and image might come from joined data
      handymanName: json['handymanName'] ?? json['handyman']?['name'] ?? '',
      handymanImage: json['handymanImage'] ?? json['handyman']?['profileImageUrl'],
      // Backend uses bidAmount, Flutter uses proposedPrice
      proposedPrice: (json['bidAmount'] ?? json['proposedPrice'])?.toDouble() ?? 0.0,
      message: json['message'] ?? '',
      // Backend uses UPPERCASE status, Flutter uses lowercase
      status: _mapStatus(json['status']),
      createdAt: DateTime.parse(json['createdAt']),
      rating: json['rating']?.toDouble() ?? json['handyman']?['rating']?.toDouble(),
      completedJobs: json['completedJobs'] ?? json['handyman']?['completedJobs'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'jobId': jobId,
      'handymanId': handymanId,
      // Backend expects bidAmount, not proposedPrice
      'bidAmount': proposedPrice,
      'message': message,
      // Backend expects UPPERCASE enum
      'status': status.name.toUpperCase(),
    };
  }

  /// Map backend status (UPPERCASE) to Flutter BidStatus enum (lowercase)
  static BidStatus _mapStatus(String? status) {
    if (status == null) return BidStatus.pending;
    try {
      // Try direct lowercase match first
      return BidStatus.values.byName(status.toLowerCase());
    } catch (e) {
      // Fallback for unknown statuses
      return BidStatus.pending;
    }
  }
}
