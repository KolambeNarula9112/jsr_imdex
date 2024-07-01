import 'dart:convert';

class LoginResponse {
  final String status;
  final bool isVerified;
  final String message;
  final String accessToken;
  final User user;

  LoginResponse({
    required this.status,
    required this.isVerified,
    required this.message,
    required this.accessToken,
    required this.user,
  });

  factory LoginResponse.fromJson(Map<String, dynamic> json) {
    return LoginResponse(
      status: json['status'],
      isVerified: json['isVerified'],
      message: json['message'],
      accessToken: json['accessToken'],
      user: User.fromJson(json['user']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'status': status,
      'isVerified': isVerified,
      'message': message,
      'accessToken': accessToken,
      'user': user.toJson(),
    };
  }
}

class User {
  final String id;
  final String name;
  final String email;
  final String phone;
  final String password;
  final String role;
  final String status;
  final String profilepic;
  final String usertype;

  User({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.password,
    required this.role,
    required this.status,
    required this.profilepic,
    required this.usertype,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['_id'],
      name: json['name'],
      email: json['email'],
      phone: json['phone'],
      password: json['password'],
      role: json['role'],
      status: json['status'],
      profilepic: json['profilepic'],
      usertype: json['usertype'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'name': name,
      'email': email,
      'phone': phone,
      'password': password,
      'role': role,
      'status': status,
      'profilepic': profilepic,
      'usertype': usertype,
    };
  }
}
