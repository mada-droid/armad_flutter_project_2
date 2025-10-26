import '../../domain/entities/user_profile.dart';

class UserProfileModel extends UserProfile {
  UserProfileModel({
    required String id,
    required String email,
    required String name,
    String? phoneNumber,
    required UserType userType,
    String? profileImageUrl,
    String? bio,
    String? address,
    double? latitude,
    double? longitude,
    double? rating,
    int? completedJobs,
    List<String>? skills,
    List<String>? certifications,
    int? yearsOfExperience,
    bool isVerified = false,
    required DateTime createdAt,
  }) : super(
          id: id,
          email: email,
          name: name,
          phoneNumber: phoneNumber,
          userType: userType,
          profileImageUrl: profileImageUrl,
          bio: bio,
          address: address,
          latitude: latitude,
          longitude: longitude,
          rating: rating,
          completedJobs: completedJobs,
          skills: skills,
          certifications: certifications,
          yearsOfExperience: yearsOfExperience,
          isVerified: isVerified,
          createdAt: createdAt,
        );

  factory UserProfileModel.fromJson(Map<String, dynamic> json) {
    return UserProfileModel(
      id: json['id'],
      email: json['email'],
      name: json['name'],
      phoneNumber: json['phoneNumber'],
      userType: UserType.values.byName(json['userType']),
      profileImageUrl: json['profileImageUrl'],
      bio: json['bio'],
      address: json['address'],
      latitude: json['latitude']?.toDouble(),
      longitude: json['longitude']?.toDouble(),
      rating: json['rating']?.toDouble(),
      completedJobs: json['completedJobs'],
      skills: json['skills'] != null ? List<String>.from(json['skills']) : null,
      certifications: json['certifications'] != null
          ? List<String>.from(json['certifications'])
          : null,
      yearsOfExperience: json['yearsOfExperience'],
      isVerified: json['isVerified'] ?? false,
      createdAt: DateTime.parse(json['createdAt']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'email': email,
      'name': name,
      'phoneNumber': phoneNumber,
      'userType': userType.name,
      'profileImageUrl': profileImageUrl,
      'bio': bio,
      'address': address,
      'latitude': latitude,
      'longitude': longitude,
      'rating': rating,
      'completedJobs': completedJobs,
      'skills': skills,
      'certifications': certifications,
      'yearsOfExperience': yearsOfExperience,
      'isVerified': isVerified,
      'createdAt': createdAt.toIso8601String(),
    };
  }
}