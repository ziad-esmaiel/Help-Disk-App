// To parse this JSON data, do
//
//     final user = userFromJson(jsonString);

import 'dart:convert';

List<User> userFromJson(String str) =>
    List<User>.from(json.decode(str).map((x) => User.fromJson(x)));

String userToJson(List<User> data) =>
    json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class User {
  final int? id;
  final DateTime? createdAt;
  final String userName;
  final String gmail;
  final String password;
  final int roleId;

  User({
    this.id,
    this.createdAt,
    required this.userName,
    required this.gmail,
    required this.password,
    this.roleId = 0,
  });

  factory User.fromJson(Map<String, dynamic> json) => User(
    id: json["id"],
    createdAt: json["created_at"] != null
        ? DateTime.parse(json["created_at"])
        : null,
    userName: json["userName"],
    gmail: json["gmail"],
    password: json["password"],
    roleId: json["roleId"] ?? 0,
  );

  Map<String, dynamic> toJson() => {
    "userName": userName,
    "gmail": gmail,
    "password": password,
    "roleId": roleId,
  };
}
