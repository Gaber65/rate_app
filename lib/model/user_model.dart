import 'dart:convert';

class UserModel {
  final int? userId;
  final String? userName;
  final String? userEmail;

  UserModel(
      {required this.userId,
      required this.userName,
      required this.userEmail,
      });

  factory UserModel.fromJson(Map<String ,dynamic> json) => UserModel(
        userId: json['userId'],
        userName: json['name'],
        userEmail: json['email'],
      );
}
