// To parse this JSON data, do
//
//     final complain = complainFromJson(jsonString);

import 'dart:convert';

List<Complain> complainFromJson(String str) =>
    List<Complain>.from(json.decode(str).map((x) => Complain.fromJson(x)));

String complainToJson(List<Complain> data) =>
    json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class Complain {
  final int? id;
  final DateTime? createdAt;
  final String complainTitle;
  final String? image;
  final bool isFinished;
  final bool isCashed;
  final int userId;
  final String complainDescription;
  final String? resp;
  final bool isSeen;

  Complain({
    this.id,
    this.createdAt,
    required this.complainTitle,
    this.image,
    this.resp,
    required this.userId,
    required this.complainDescription,
    this.isFinished = false,
    this.isCashed = false,
    this.isSeen=false,
  });

  factory Complain.fromJson(Map<String, dynamic> json) => Complain(
    id: json["id"],
    createdAt: json["created_at"] != null
        ? DateTime.parse(json["created_at"])
        : null,
    complainTitle: json["complainTitle"],
    image: json["image"],
    isFinished: json["isFinished"] ?? false,
    isCashed: json["isCashed"] ?? false,
    userId: json["userId"],
    complainDescription: json["complainDescription"],
    resp: json["resp"],
      isSeen: json["isSeen"]
  );

  Map<String, dynamic> toJson() {
    final map = {
      "complainTitle": complainTitle,
      "image": image,
      "isFinished": isFinished,
      "isCashed": isCashed,
      "userId": userId,
      "complainDescription": complainDescription,
      "resp": resp,
      "isSeen":isSeen,
    };

    if (id != null) {
      map["id"] = id;
    }

    return map;
  }
}
