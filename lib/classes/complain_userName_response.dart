// To parse this JSON data, do
//
//     final complainWithUserName = complainWithUserNameFromJson(jsonString);

import 'package:meta/meta.dart';
import 'dart:convert';

List<ComplainWithUserName> complainWithUserNameFromJson(String str) => List<ComplainWithUserName>.from(json.decode(str).map((x) => ComplainWithUserName.fromJson(x)));

String complainWithUserNameToJson(List<ComplainWithUserName> data) => json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class ComplainWithUserName {
  final int id;
  final DateTime createdAt;
  final String complainTitle;
  final dynamic image;
  final bool isFinished;
  final bool isCashed;
  final int userId;
  final String complainDescription;
  final String? resp;
  final bool isSeen;
  final User user;

  ComplainWithUserName({
    required this.id,
    required this.createdAt,
    required this.complainTitle,
    required this.image,
    required this.isFinished,
    required this.isCashed,
    required this.userId,
    required this.complainDescription,
    required this.resp,
    required this.isSeen,
    required this.user,
  });

  factory ComplainWithUserName.fromJson(Map<String, dynamic> json) => ComplainWithUserName(
    id: json["id"],
    createdAt: DateTime.parse(json["created_at"]),
    complainTitle: json["complainTitle"],
    image: json["image"],
    isFinished: json["isFinished"],
    isCashed: json["isCashed"],
    userId: json["userId"],
    complainDescription: json["complainDescription"],
    resp: json["resp"],
    isSeen: json["isSeen"],
    user: User.fromJson(json["User"]),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "created_at": createdAt.toIso8601String(),
    "complainTitle": complainTitle,
    "image": image,
    "isFinished": isFinished,
    "isCashed": isCashed,
    "userId": userId,
    "complainDescription": complainDescription,
    "resp": resp,
    "isSeen": isSeen,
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
