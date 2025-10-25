class User {
  final String id;
  final String email;
  final String name;
  final String? phoneNumber;
  final UserType userType;
  final String? profileImageUrl;

  User({
    required this.id,
    required this.email,
    required this.name,
    this.phoneNumber,
    required this.userType,
    this.profileImageUrl,
  });
}

enum UserType { client, handyman, admin }