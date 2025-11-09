import '../../domain/entities/user.dart';

class UserModel extends User {
  UserModel({
    required String id,
    required String email,
    required String name,
    String? phoneNumber,
    required UserType userType,
    String? profileImageUrl,
  }) : super(
          id: id,
          email: email,
          name: name,
          phoneNumber: phoneNumber,
          userType: userType,
          profileImageUrl: profileImageUrl,
        );

  factory UserModel.fromJson(Map<String, dynamic> json) {
    // Backend sends firstName and lastName separately, combine them
    final firstName = json['firstName'] ?? '';
    final lastName = json['lastName'] ?? '';
    final name = '$firstName${lastName.isNotEmpty ? ' $lastName' : ''}'.trim();

    // Backend uses 'role' field (ENUM: CLIENT, HANDYMAN, ADMIN)
    final roleString = json['role'] ?? json['userType'] ?? 'CLIENT';
    final userType = _mapRoleToUserType(roleString);

    return UserModel(
      id: json['id'] ?? json['userId'] ?? '',
      email: json['email'] ?? '',
      name: name.isNotEmpty ? name : (json['name'] ?? ''),
      phoneNumber: json['phoneNumber'],
      userType: userType,
      profileImageUrl: json['profileImageUrl'],
    );
  }

  Map<String, dynamic> toJson() {
    // Split name into firstName and lastName for backend
    final nameParts = name.split(' ');
    final firstName = nameParts.isNotEmpty ? nameParts.first : '';
    final lastName = nameParts.length > 1 ? nameParts.sublist(1).join(' ') : '';

    return {
      'id': id,
      'email': email,
      'firstName': firstName,
      'lastName': lastName,
      'phoneNumber': phoneNumber,
      'role': userType.name.toUpperCase(), // Backend expects UPPERCASE enum
      'profileImageUrl': profileImageUrl,
    };
  }

  /// Map backend role string to UserType enum
  static UserType _mapRoleToUserType(String role) {
    switch (role.toUpperCase()) {
      case 'CLIENT':
        return UserType.client;
      case 'HANDYMAN':
        return UserType.handyman;
      case 'ADMIN':
        return UserType.admin;
      default:
        // Try lowercase match (for backward compatibility)
        try {
          return UserType.values.byName(role.toLowerCase());
        } catch (e) {
          return UserType.client; // Default to client
        }
    }
  }
}