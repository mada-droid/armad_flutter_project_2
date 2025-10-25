import '../../domain/entities/offer.dart';

class OfferModel extends Offer {
  OfferModel({
    required String id,
    required String jobId,
    required String handymanId,
    required String handymanName,
    String? handymanImage,
    required double proposedPrice,
    required String message,
    required OfferStatus status,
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

  factory OfferModel.fromJson(Map<String, dynamic> json) {
    return OfferModel(
      id: json['id'],
      jobId: json['jobId'],
      handymanId: json['handymanId'],
      handymanName: json['handymanName'],
      handymanImage: json['handymanImage'],
      proposedPrice: json['proposedPrice'].toDouble(),
      message: json['message'],
      status: OfferStatus.values.byName(json['status']),
      createdAt: DateTime.parse(json['createdAt']),
      rating: json['rating']?.toDouble(),
      completedJobs: json['completedJobs'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'jobId': jobId,
      'handymanId': handymanId,
      'handymanName': handymanName,
      'handymanImage': handymanImage,
      'proposedPrice': proposedPrice,
      'message': message,
      'status': status.name,
      'createdAt': createdAt.toIso8601String(),
      'rating': rating,
      'completedJobs': completedJobs,
    };
  }
}