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
    return JobModel(
      id: json['id'],
      title: json['title'],
      description: json['description'],
      initialPrice: json['initialPrice'].toDouble(),
      status: JobStatus.values.byName(json['status']),
      userId: json['userId'],
      category: json['category'],
      createdAt: DateTime.parse(json['createdAt']),
      scheduledDate: json['scheduledDate'] != null
          ? DateTime.parse(json['scheduledDate'])
          : null,
      images: json['images'] != null ? List<String>.from(json['images']) : null,
      location: json['location'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'initialPrice': initialPrice,
      'status': status.name,
      'userId': userId,
      'category': category,
      'createdAt': createdAt.toIso8601String(),
      'scheduledDate': scheduledDate?.toIso8601String(),
      'images': images,
      'location': location,
    };
  }
}
