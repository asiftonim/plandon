// To parse this JSON data, do
//
//     final getSingleEventModel = getSingleEventModelFromJson(jsonString);

import 'dart:convert';

GetSingleEventModel getSingleEventModelFromJson(String str) =>
    GetSingleEventModel.fromJson(json.decode(str));

String getSingleEventModelToJson(GetSingleEventModel data) =>
    json.encode(data.toJson());

class GetSingleEventModel {
  bool? success;
  String? message;
  Data? data;

  GetSingleEventModel({this.success, this.message, this.data});

  factory GetSingleEventModel.fromJson(Map<String, dynamic> json) =>
      GetSingleEventModel(
        success: json["success"],
        message: json["message"],
        data: json["data"] == null ? null : Data.fromJson(json["data"]),
      );

  Map<String, dynamic> toJson() => {
    "success": success,
    "message": message,
    "data": data?.toJson(),
  };
}

class Data {
  String? id;
  String? title;
  String? description;
  String? startTime;
  DateTime? startDate;
  String? placeName;
  Location? location;
  String? eventType;
  int? cancelThresholdCount;
  String? status;
  String? myStatus;
  String? hostId;
  int? acceptedCount;
  int? optOutCount;
  int? invitedCount;
  int? cancelCount;
  DateTime? createdAt;
  DateTime? updatedAt;
  Host? host;
  List<Me>? participants;
  Me? me;
  List<Me>? hostsParticipants;
  List<Me>? pendingParticipants;
  List<Me>? acceptedParticipants;
  List<Me>? cancelledParticipants;

  Data({
    this.id,
    this.title,
    this.description,
    this.startTime,
    this.startDate,
    this.placeName,
    this.location,
    this.eventType,
    this.cancelThresholdCount,
    this.status,
    this.myStatus,
    this.hostId,
    this.acceptedCount,
    this.optOutCount,
    this.invitedCount,
    this.cancelCount,
    this.createdAt,
    this.updatedAt,
    this.host,
    this.participants,
    this.me,
    this.hostsParticipants,
    this.pendingParticipants,
    this.acceptedParticipants,
    this.cancelledParticipants,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    id: json["id"],
    title: json["title"],
    description: json["description"],
    startTime: json["startTime"],
    startDate: json["startDate"] == null
        ? null
        : DateTime.parse(json["startDate"]),
    placeName: json["placeName"],
    location: json["location"] == null
        ? null
        : Location.fromJson(json["location"]),
    eventType: json["eventType"],
    cancelThresholdCount: json["cancelThresholdCount"],
    status: json["status"],
    myStatus: json["myStatus"],
    hostId: json["hostId"],
    acceptedCount: json["acceptedCount"],
    optOutCount: json["optOutCount"],
    invitedCount: json["invitedCount"],
    cancelCount: json["cancelCount"],
    createdAt: json["createdAt"] == null
        ? null
        : DateTime.parse(json["createdAt"]),
    updatedAt: json["updatedAt"] == null
        ? null
        : DateTime.parse(json["updatedAt"]),
    host: json["host"] == null ? null : Host.fromJson(json["host"]),
    participants: json["participants"] == null
        ? []
        : List<Me>.from(json["participants"]!.map((x) => Me.fromJson(x))),
    me: json["me"] == null ? null : Me.fromJson(json["me"]),
    hostsParticipants: json["hostsParticipants"] == null
        ? []
        : List<Me>.from(json["hostsParticipants"]!.map((x) => Me.fromJson(x))),
    pendingParticipants: json["pendingParticipants"] == null
        ? []
        : List<Me>.from(
            json["pendingParticipants"]!.map((x) => Me.fromJson(x)),
          ),
    acceptedParticipants: json["acceptedParticipants"] == null
        ? []
        : List<Me>.from(
            json["acceptedParticipants"]!.map((x) => Me.fromJson(x)),
          ),
    cancelledParticipants: json["cancelledParticipants"] == null
        ? []
        : List<Me>.from(
            json["cancelledParticipants"]!.map((x) => Me.fromJson(x)),
          ),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "title": title,
    "description": description,
    "startTime": startTime,
    "startDate":
        "${startDate!.year.toString().padLeft(4, '0')}-${startDate!.month.toString().padLeft(2, '0')}-${startDate!.day.toString().padLeft(2, '0')}",
    "placeName": placeName,
    "location": location?.toJson(),
    "eventType": eventType,
    "cancelThresholdCount": cancelThresholdCount,
    "status": status,
    "myStatus": myStatus,
    "hostId": hostId,
    "acceptedCount": acceptedCount,
    "optOutCount": optOutCount,
    "invitedCount": invitedCount,
    "cancelCount": cancelCount,
    "createdAt": createdAt?.toIso8601String(),
    "updatedAt": updatedAt?.toIso8601String(),
    "host": host?.toJson(),
    "participants": participants == null
        ? []
        : List<dynamic>.from(participants!.map((x) => x.toJson())),
    "me": me?.toJson(),
    "hostsParticipants": hostsParticipants == null
        ? []
        : List<dynamic>.from(hostsParticipants!.map((x) => x.toJson())),
    "pendingParticipants": pendingParticipants == null
        ? []
        : List<dynamic>.from(pendingParticipants!.map((x) => x.toJson())),
    "acceptedParticipants": acceptedParticipants == null
        ? []
        : List<dynamic>.from(acceptedParticipants!.map((x) => x.toJson())),
    "cancelledParticipants": cancelledParticipants == null
        ? []
        : List<dynamic>.from(cancelledParticipants!.map((x) => x.toJson())),
  };
}

class Me {
  String? userId;
  String? rsvpStatus;
  String? role;
  Host? user;

  Me({this.userId, this.rsvpStatus, this.role, this.user});

  factory Me.fromJson(Map<String, dynamic> json) => Me(
    userId: json["userId"],
    rsvpStatus: json["rsvpStatus"],
    role: json["role"],
    user: json["user"] == null ? null : Host.fromJson(json["user"]),
  );

  Map<String, dynamic> toJson() => {
    "userId": userId,
    "rsvpStatus": rsvpStatus,
    "role": role,
    "user": user?.toJson(),
  };
}

class Host {
  String? fullName;
  dynamic avatar;

  Host({this.fullName, this.avatar});

  factory Host.fromJson(Map<String, dynamic> json) =>
      Host(fullName: json["fullName"], avatar: json["avatar"]);

  Map<String, dynamic> toJson() => {"fullName": fullName, "avatar": avatar};
}

class Location {
  double? lat;
  double? lng;

  Location({this.lat, this.lng});

  factory Location.fromJson(Map<String, dynamic> json) =>
      Location(lat: json["lat"]?.toDouble(), lng: json["lng"]?.toDouble());

  Map<String, dynamic> toJson() => {"lat": lat, "lng": lng};
}

class EnumValues<T> {
  Map<String, T> map;
  late Map<T, String> reverseMap;

  EnumValues(this.map);

  Map<T, String> get reverse {
    reverseMap = map.map((k, v) => MapEntry(v, k));
    return reverseMap;
  }
}
