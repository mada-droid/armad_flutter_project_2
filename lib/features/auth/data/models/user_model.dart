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
    return UserModel(
      id: json['id'],
      email: json['email'],
      name: json['name'],
      phoneNumber: json['phoneNumber'],
      userType: UserType.values.byName(json['userType']),
      profileImageUrl: json['profileImageUrl'],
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
    };
  }
}