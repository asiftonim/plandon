// To parse this JSON data, do
//
//     final profileModel = profileModelFromJson(jsonString);

import 'dart:convert';

ProfileModel profileModelFromJson(String str) => ProfileModel.fromJson(json.decode(str));

String profileModelToJson(ProfileModel data) => json.encode(data.toJson());

class ProfileModel {
    bool? success;
    String? message;
    Data? data;

    ProfileModel({
        this.success,
        this.message,
        this.data,
    });

    factory ProfileModel.fromJson(Map<String, dynamic> json) => ProfileModel(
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
    List<dynamic>? userPermissions;

    Data({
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
        this.userPermissions,
    });

    factory Data.fromJson(Map<String, dynamic> json) => Data(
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
        userPermissions: json["userPermissions"] == null ? [] : List<dynamic>.from(json["userPermissions"]!.map((x) => x)),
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
        "userPermissions": userPermissions == null ? [] : List<dynamic>.from(userPermissions!.map((x) => x)),
    };
}
