import '../../domain/entities/nearby_handyman.dart';

class NearbyHandymanModel extends NearbyHandyman {
  NearbyHandymanModel({
    required String id,
    required String name,
    String? profileImage,
    required double rating,
    required int completedJobs,
    required double distance,
    required double latitude,
    required double longitude,
    required List<String> skills,
  }) : super(
          id: id,
          name: name,
          profileImage: profileImage,
          rating: rating,
          completedJobs: completedJobs,
          distance: distance,
          latitude: latitude,
          longitude: longitude,
          skills: skills,
        );

  factory NearbyHandymanModel.fromJson(Map<String, dynamic> json) {
    return NearbyHandymanModel(
      id: json['id'],
      name: json['name'],
      profileImage: json['profileImage'],
      rating: json['rating'].toDouble(),
      completedJobs: json['completedJobs'],
      distance: json['distance'].toDouble(),
      latitude: json['latitude'].toDouble(),
      longitude: json['longitude'].toDouble(),
      skills: List<String>.from(json['skills']),
    );
  }
}