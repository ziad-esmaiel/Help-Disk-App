// To parse this JSON data, do
//
//     final userWithComplains = userWithComplainsFromJson(jsonString);

import 'package:meta/meta.dart';
import 'dart:convert';

List<UserWithComplains> userWithComplainsFromJson(String str) => List<UserWithComplains>.from(json.decode(str).map((x) => UserWithComplains.fromJson(x)));

String userWithComplainsToJson(List<UserWithComplains> data) => json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class UserWithComplains {
  final DateTime createdAt;
  final String complainTitle;
  final bool isFinished;
  final int id;
  final User user;

  UserWithComplains({
    required this.createdAt,
    required this.complainTitle,
    required this.isFinished,
    required this.id,
    required this.user,
  });

  factory UserWithComplains.fromJson(Map<String, dynamic> json) => UserWithComplains(
    createdAt: DateTime.parse(json["created_at"]),
    complainTitle: json["complainTitle"],
    isFinished: json["isFinished"],
    id: json["id"],
    user: User.fromJson(json["User"]),
  );

  Map<String, dynamic> toJson() => {
    "created_at": createdAt.toIso8601String(),
    "complainTitle": complainTitle,
    "isFinished": isFinished,
    "id": id,
    "User": user.toJson(),
  };
}

class User {
  final String userName;

  User({
    required this.userName,
  });

  factory User.fromJson(Map<String, dynamic> json) => User(
    userName: json["userName"],
  );

  Map<String, dynamic> toJson() => {
    "userName": userName,
  };
}
