// To parse this JSON data, do
//
//     final incomingRequestContactModel = incomingRequestContactModelFromJson(jsonString);

import 'dart:convert';

IncomingRequestContactModel incomingRequestContactModelFromJson(String str) => IncomingRequestContactModel.fromJson(json.decode(str));

String incomingRequestContactModelToJson(IncomingRequestContactModel data) => json.encode(data.toJson());

class IncomingRequestContactModel {
    bool? success;
    String? message;
    List<Datum>? data;

    IncomingRequestContactModel({
        this.success,
        this.message,
        this.data,
    });

    factory IncomingRequestContactModel.fromJson(Map<String, dynamic> json) => IncomingRequestContactModel(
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
    String? senderId;
    String? receiverId;
    String? status;
    bool? isFavorite;
    DateTime? createdAt;
    DateTime? updatedAt;
    Sender? sender;

    Datum({
        this.id,
        this.senderId,
        this.receiverId,
        this.status,
        this.isFavorite,
        this.createdAt,
        this.updatedAt,
        this.sender,
    });

    factory Datum.fromJson(Map<String, dynamic> json) => Datum(
        id: json["id"],
        senderId: json["senderId"],
        receiverId: json["receiverId"],
        status: json["status"],
        isFavorite: json["isFavorite"],
        createdAt: json["createdAt"] == null ? null : DateTime.parse(json["createdAt"]),
        updatedAt: json["updatedAt"] == null ? null : DateTime.parse(json["updatedAt"]),
        sender: json["sender"] == null ? null : Sender.fromJson(json["sender"]),
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "senderId": senderId,
        "receiverId": receiverId,
        "status": status,
        "isFavorite": isFavorite,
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
    dynamic avatar;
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
    dynamic birthYear;
    dynamic gender;
    dynamic raceEthnicity;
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
