import 'dart:convert';

class VenueRatingResponseModel {
    bool? success;
    String? message;
    Data? data;
    int? code;

    VenueRatingResponseModel({
        this.success,
        this.message,
        this.data,
        this.code,
    });

    VenueRatingResponseModel copyWith({
        bool? success,
        String? message,
        Data? data,
        int? code,
    }) => 
        VenueRatingResponseModel(
            success: success ?? this.success,
            message: message ?? this.message,
            data: data ?? this.data,
            code: code ?? this.code,
        );

    factory VenueRatingResponseModel.fromRawJson(String str) => VenueRatingResponseModel.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory VenueRatingResponseModel.fromJson(Map<String, dynamic> json) => VenueRatingResponseModel(
        success: json["success"],
        message: json["message"],
        data: json["data"] == null ? null : Data.fromJson(json["data"]),
        code: json["code"],
    );

    Map<String, dynamic> toJson() => {
        "success": success,
        "message": message,
        "data": data?.toJson(),
        "code": code,
    };
}

class Data {
    int? id;
    String? comment;
    String? rating;
    DateTime? createdAt;
    User? user;

    Data({
        this.id,
        this.comment,
        this.rating,
        this.createdAt,
        this.user,
    });

    Data copyWith({
        int? id,
        String? comment,
        String? rating,
        DateTime? createdAt,
        User? user,
    }) => 
        Data(
            id: id ?? this.id,
            comment: comment ?? this.comment,
            rating: rating ?? this.rating,
            createdAt: createdAt ?? this.createdAt,
            user: user ?? this.user,
        );

    factory Data.fromRawJson(String str) => Data.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory Data.fromJson(Map<String, dynamic> json) => Data(
        id: json["id"],
        comment: json["comment"],
        rating: json["rating"],
        createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
        user: json["user"] == null ? null : User.fromJson(json["user"]),
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "comment": comment,
        "rating": rating,
        "created_at": createdAt?.toIso8601String(),
        "user": user?.toJson(),
    };
}

class User {
    int? id;
    String? name;
    dynamic avatar;

    User({
        this.id,
        this.name,
        this.avatar,
    });

    User copyWith({
        int? id,
        String? name,
        dynamic avatar,
    }) => 
        User(
            id: id ?? this.id,
            name: name ?? this.name,
            avatar: avatar ?? this.avatar,
        );

    factory User.fromRawJson(String str) => User.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory User.fromJson(Map<String, dynamic> json) => User(
        id: json["id"],
        name: json["name"],
        avatar: json["avatar"],
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "avatar": avatar,
    };
}
