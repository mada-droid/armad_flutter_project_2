class UserProfile {
  final String id;
  final String email;
  final String name;
  final String? phoneNumber;
  final UserType userType;
  final String? profileImageUrl;
  final String? bio;
  final String? address;
  final double? latitude;
  final double? longitude;
  final double? rating;
  final int? completedJobs;
  final List<String>? skills;
  final List<String>? certifications;
  final int? yearsOfExperience;
  final bool isVerified;
  final DateTime createdAt;

  UserProfile({
    required this.id,
    required this.email,
    required this.name,
    this.phoneNumber,
    required this.userType,
    this.profileImageUrl,
    this.bio,
    this.address,
    this.latitude,
    this.longitude,
    this.rating,
    this.completedJobs,
    this.skills,
    this.certifications,
    this.yearsOfExperience,
    this.isVerified = false,
    required this.createdAt,
  });
}

enum UserType { client, handyman, admin }