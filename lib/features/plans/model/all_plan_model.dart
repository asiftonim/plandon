// To parse this JSON data, do
//
//     final allPlanModel = allPlanModelFromJson(jsonString);

import 'dart:convert';

AllPlanModel allPlanModelFromJson(String str) => AllPlanModel.fromJson(json.decode(str));

String allPlanModelToJson(AllPlanModel data) => json.encode(data.toJson());

class AllPlanModel {
    bool? success;
    String? message;
    Meta? meta;
    Data? data;

    AllPlanModel({
        this.success,
        this.message,
        this.meta,
        this.data,
    });

    factory AllPlanModel.fromJson(Map<String, dynamic> json) => AllPlanModel(
        success: json["success"],
        message: json["message"],
        meta: json["meta"] == null ? null : Meta.fromJson(json["meta"]),
        data: json["data"] == null ? null : Data.fromJson(json["data"]),
    );

    Map<String, dynamic> toJson() => {
        "success": success,
        "message": message,
        "meta": meta?.toJson(),
        "data": data?.toJson(),
    };
}

class Data {
    List<Event>? events;

    Data({
        this.events,
    });

    factory Data.fromJson(Map<String, dynamic> json) => Data(
        events: json["events"] == null ? [] : List<Event>.from(json["events"]!.map((x) => Event.fromJson(x))),
    );

    Map<String, dynamic> toJson() => {
        "events": events == null ? [] : List<dynamic>.from(events!.map((x) => x.toJson())),
    };
}

class Event {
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
    List<Host>? participants;
    Me? me;

    Event({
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
    });

    factory Event.fromJson(Map<String, dynamic> json) => Event(
        id: json["id"],
        title: json["title"],
        description: json["description"],
        startTime: json["startTime"],
        startDate: json["startDate"] == null ? null : DateTime.parse(json["startDate"]),
        placeName: json["placeName"],
        location: json["location"] == null ? null : Location.fromJson(json["location"]),
        eventType: json["eventType"],
        cancelThresholdCount: json["cancelThresholdCount"],
        status: json["status"],
        myStatus: json["myStatus"],
        hostId: json["hostId"],
        acceptedCount: json["acceptedCount"],
        optOutCount: json["optOutCount"],
        invitedCount: json["invitedCount"],
        cancelCount: json["cancelCount"],
        createdAt: json["createdAt"] == null ? null : DateTime.parse(json["createdAt"]),
        updatedAt: json["updatedAt"] == null ? null : DateTime.parse(json["updatedAt"]),
        host: json["host"] == null ? null : Host.fromJson(json["host"]),
        participants: json["participants"] == null ? [] : List<Host>.from(json["participants"]!.map((x) => Host.fromJson(x))),
        me: json["me"] == null ? null : Me.fromJson(json["me"]),
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "title": title,
        "description": description,
        "startTime": startTime,
        "startDate": "${startDate!.year.toString().padLeft(4, '0')}-${startDate!.month.toString().padLeft(2, '0')}-${startDate!.day.toString().padLeft(2, '0')}",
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
        "participants": participants == null ? [] : List<dynamic>.from(participants!.map((x) => x.toJson())),
        "me": me?.toJson(),
    };
}

class Host {
    String? fullName;
    String? avatar;

    Host({
        this.fullName,
        this.avatar,
    });

    factory Host.fromJson(Map<String, dynamic> json) => Host(
        fullName: json["fullName"],
        avatar: json["avatar"],
    );

    Map<String, dynamic> toJson() => {
        "fullName": fullName,
        "avatar": avatar,
    };
}

class Location {
    double? lat;
    double? lng;

    Location({
        this.lat,
        this.lng,
    });

    factory Location.fromJson(Map<String, dynamic> json) => Location(
        lat: json["lat"]?.toDouble(),
        lng: json["lng"]?.toDouble(),
    );

    Map<String, dynamic> toJson() => {
        "lat": lat,
        "lng": lng,
    };
}

class Me {
    String? userId;
    String? rsvpStatus;
    Host? user;

    Me({
        this.userId,
        this.rsvpStatus,
        this.user,
    });

    factory Me.fromJson(Map<String, dynamic> json) => Me(
        userId: json["userId"],
        rsvpStatus: json["rsvpStatus"],
        user: json["user"] == null ? null : Host.fromJson(json["user"]),
    );

    Map<String, dynamic> toJson() => {
        "userId": userId,
        "rsvpStatus": rsvpStatus,
        "user": user?.toJson(),
    };
}

class Meta {
    int? page;
    int? limit;
    int? total;

    Meta({
        this.page,
        this.limit,
        this.total,
    });

    factory Meta.fromJson(Map<String, dynamic> json) => Meta(
        page: json["page"],
        limit: json["limit"],
        total: json["total"],
    );

    Map<String, dynamic> toJson() => {
        "page": page,
        "limit": limit,
        "total": total,
    };
}
