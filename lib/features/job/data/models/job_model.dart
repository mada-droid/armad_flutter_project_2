import '../../domain/entities/job.dart';

class JobModel extends Job {
  JobModel({
    required String id,
    required String title,
    required String description,
    required double initialPrice,
    required JobStatus status,
    required String userId,
    String? category,
    required DateTime createdAt,
    DateTime? scheduledDate,
    List<String>? images,
    String? location,
  }) : super(
          id: id,
          title: title,
          description: description,
          initialPrice: initialPrice,
          status: status,
          userId: userId,
          category: category,
          createdAt: createdAt,
          scheduledDate: scheduledDate,
          images: images,
          location: location,
        );

  factory JobModel.fromJson(Map<String, dynamic> json) {
    // Backend sends city and governorate separately, combine them
    final city = json['city'] ?? '';
    final governorate = json['governorate'] ?? '';
    final location = city.isNotEmpty
        ? (governorate.isNotEmpty ? '$city, $governorate' : city)
        : '';

    return JobModel(
      id: json['id'],
      title: json['title'],
      description: json['description'],
      // Backend uses budgetMax, Flutter uses initialPrice
      initialPrice: (json['budgetMax'] ?? json['initialPrice'])?.toDouble() ?? 0.0,
      // Backend uses UPPERCASE status, Flutter uses lowercase
      status: _mapStatus(json['status']),
      // Backend uses clientId, Flutter uses userId
      userId: json['clientId'] ?? json['userId'] ?? '',
      category: json['category'],
      createdAt: DateTime.parse(json['createdAt']),
      // Backend uses scheduledStart, Flutter uses scheduledDate
      scheduledDate: json['scheduledStart'] != null
          ? DateTime.parse(json['scheduledStart'])
          : (json['scheduledDate'] != null
              ? DateTime.parse(json['scheduledDate'])
              : null),
      images: json['images'] != null ? List<String>.from(json['images']) : null,
      location: location.isNotEmpty ? location : json['location'],
    );
  }

  /// Map backend status (UPPERCASE) to Flutter JobStatus enum (lowercase)
  static JobStatus _mapStatus(String? status) {
    if (status == null) return JobStatus.pending;
    try {
      // Try direct lowercase match first
      return JobStatus.values.byName(status.toLowerCase());
    } catch (e) {
      // Fallback for unknown statuses
      return JobStatus.pending;
    }
  }

  Map<String, dynamic> toJson() {
    // Parse location string back to city and governorate
    final locationParts = location?.split(',') ?? [];
    final city = locationParts.isNotEmpty ? locationParts[0].trim() : '';
    final governorate = locationParts.length > 1 ? locationParts[1].trim() : city;

    return {
      'id': id,
      'clientId': userId, // Backend expects clientId
      'title': title,
      'description': description,
      // Backend expects budgetMin and budgetMax (calculate min as 80% of max)
      'budgetMin': (initialPrice * 0.8).toDouble(),
      'budgetMax': initialPrice,
      'category': category?.toUpperCase(), // Backend expects UPPERCASE
      'status': status.name.toUpperCase(), // Backend expects UPPERCASE enum
      'city': city,
      'governorate': governorate,
      'scheduledStart': scheduledDate?.toIso8601String(), // Backend uses scheduledStart
      'images': images,
      'createdAt': createdAt.toIso8601String(),
    };
  }
}
