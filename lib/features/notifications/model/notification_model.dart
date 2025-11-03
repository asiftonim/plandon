// To parse this JSON data, do
//
//     final notificationModel = notificationModelFromJson(jsonString);

import 'dart:convert';

NotificationModel notificationModelFromJson(String str) => NotificationModel.fromJson(json.decode(str));

String notificationModelToJson(NotificationModel data) => json.encode(data.toJson());

class NotificationModel {
    bool? success;
    String? message;
    List<Datum>? data;

    NotificationModel({
        this.success,
        this.message,
        this.data,
    });

    factory NotificationModel.fromJson(Map<String, dynamic> json) => NotificationModel(
        success: json["success"],
        message: json["message"],
        data: json["data"] == null ? [] : List<Datum>.from(json["data"]!.map((x) => Datum.fromJson(x))),
    );

    Map<String, dynamic> toJson() => {
        "success": success,
        "message": message,
        "data": data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson())),
    };
}

class Datum {
    String? id;
    String? receiverId;
    String? senderId;
    String? eventId;
    dynamic reportId;
    dynamic contactId;
    String? body;
    String? type;
    String? title;
    DateTime? createdAt;
    DateTime? updatedAt;
    Sender? sender;

    Datum({
        this.id,
        this.receiverId,
        this.senderId,
        this.eventId,
        this.reportId,
        this.contactId,
        this.body,
        this.type,
        this.title,
        this.createdAt,
        this.updatedAt,
        this.sender,
    });

    factory Datum.fromJson(Map<String, dynamic> json) => Datum(
        id: json["id"],
        receiverId: json["receiverId"],
        senderId: json["senderId"],
        eventId: json["eventId"],
        reportId: json["reportId"],
        contactId: json["contactId"],
        body: json["body"],
        type: json["type"],
        title: json["title"],
        createdAt: json["createdAt"] == null ? null : DateTime.parse(json["createdAt"]),
        updatedAt: json["updatedAt"] == null ? null : DateTime.parse(json["updatedAt"]),
        sender: json["sender"] == null ? null : Sender.fromJson(json["sender"]),
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "receiverId": receiverId,
        "senderId": senderId,
        "eventId": eventId,
        "reportId": reportId,
        "contactId": contactId,
        "body": body,
        "type": type,
        "title": title,
        "createdAt": createdAt?.toIso8601String(),
        "updatedAt": updatedAt?.toIso8601String(),
        "sender": sender?.toJson(),
    };
}

class Sender {
    String? id;
    String? userName;
    String? fullName;
    String? email;
    String? phoneNumber;
    String? password;
    String? fcmToken;
    String? role;
    String? status;
    String? avatar;
    bool? isEmailVerified;
    bool? isPhoneVerified;
    bool? notifyEventInvites;
    bool? notifyPlanReminders;
    bool? notifyPlanCancelled;
    bool? allowLocationSharing;
    bool? allowPersonalizedAds;
    bool? allowSearchByPhone;
    bool? allowSearchByEmail;
    bool? invisibleInSearch;
    bool? onlyInvitesFromContacts;
    int? birthYear;
    String? gender;
    String? raceEthnicity;
    int? strikeCount;
    String? strikeLevel;
    DateTime? createdAt;
    DateTime? updatedAt;

    Sender({
        this.id,
        this.userName,
        this.fullName,
        this.email,
        this.phoneNumber,
        this.password,
        this.fcmToken,
        this.role,
        this.status,
        this.avatar,
        this.isEmailVerified,
        this.isPhoneVerified,
        this.notifyEventInvites,
        this.notifyPlanReminders,
        this.notifyPlanCancelled,
        this.allowLocationSharing,
        this.allowPersonalizedAds,
        this.allowSearchByPhone,
        this.allowSearchByEmail,
        this.invisibleInSearch,
        this.onlyInvitesFromContacts,
        this.birthYear,
        this.gender,
        this.raceEthnicity,
        this.strikeCount,
        this.strikeLevel,
        this.createdAt,
        this.updatedAt,
    });

    factory Sender.fromJson(Map<String, dynamic> json) => Sender(
        id: json["id"],
        userName: json["userName"],
        fullName: json["fullName"],
        email: json["email"],
        phoneNumber: json["phoneNumber"],
        password: json["password"],
        fcmToken: json["fcmToken"],
        role: json["role"],
        status: json["status"],
        avatar: json["avatar"],
        isEmailVerified: json["isEmailVerified"],
        isPhoneVerified: json["isPhoneVerified"],
        notifyEventInvites: json["notifyEventInvites"],
        notifyPlanReminders: json["notifyPlanReminders"],
        notifyPlanCancelled: json["notifyPlanCancelled"],
        allowLocationSharing: json["allowLocationSharing"],
        allowPersonalizedAds: json["allowPersonalizedAds"],
        allowSearchByPhone: json["allowSearchByPhone"],
        allowSearchByEmail: json["allowSearchByEmail"],
        invisibleInSearch: json["invisibleInSearch"],
        onlyInvitesFromContacts: json["onlyInvitesFromContacts"],
        birthYear: json["birthYear"],
        gender: json["gender"],
        raceEthnicity: json["raceEthnicity"],
        strikeCount: json["strikeCount"],
        strikeLevel: json["strikeLevel"],
        createdAt: json["createdAt"] == null ? null : DateTime.parse(json["createdAt"]),
        updatedAt: json["updatedAt"] == null ? null : DateTime.parse(json["updatedAt"]),
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "userName": userName,
        "fullName": fullName,
        "email": email,
        "phoneNumber": phoneNumber,
        "password": password,
        "fcmToken": fcmToken,
        "role": role,
        "status": status,
        "avatar": avatar,
        "isEmailVerified": isEmailVerified,
        "isPhoneVerified": isPhoneVerified,
        "notifyEventInvites": notifyEventInvites,
        "notifyPlanReminders": notifyPlanReminders,
        "notifyPlanCancelled": notifyPlanCancelled,
        "allowLocationSharing": allowLocationSharing,
        "allowPersonalizedAds": allowPersonalizedAds,
        "allowSearchByPhone": allowSearchByPhone,
        "allowSearchByEmail": allowSearchByEmail,
        "invisibleInSearch": invisibleInSearch,
        "onlyInvitesFromContacts": onlyInvitesFromContacts,
        "birthYear": birthYear,
        "gender": gender,
        "raceEthnicity": raceEthnicity,
        "strikeCount": strikeCount,
        "strikeLevel": strikeLevel,
        "createdAt": createdAt?.toIso8601String(),
        "updatedAt": updatedAt?.toIso8601String(),
    };
}
