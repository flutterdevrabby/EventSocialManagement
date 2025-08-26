import 'dart:convert';

class FeedLikeUnlikeResponseModel {
    bool? success;
    String? message;
    Data? data;
    int? code;

    FeedLikeUnlikeResponseModel({
        this.success,
        this.message,
        this.data,
        this.code,
    });

    FeedLikeUnlikeResponseModel copyWith({
        bool? success,
        String? message,
        Data? data,
        int? code,
    }) => 
        FeedLikeUnlikeResponseModel(
            success: success ?? this.success,
            message: message ?? this.message,
            data: data ?? this.data,
            code: code ?? this.code,
        );

    factory FeedLikeUnlikeResponseModel.fromRawJson(String str) => FeedLikeUnlikeResponseModel.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory FeedLikeUnlikeResponseModel.fromJson(Map<String, dynamic> json) => FeedLikeUnlikeResponseModel(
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
    int? postId;
    int? userId;
    String? status;
    String? type;
    int? likeCount;
    User? user;

    Data({
        this.postId,
        this.userId,
        this.status,
        this.type,
        this.likeCount,
        this.user,
    });

    Data copyWith({
        int? postId,
        int? userId,
        String? status,
        String? type,
        int? likeCount,
        User? user,
    }) => 
        Data(
            postId: postId ?? this.postId,
            userId: userId ?? this.userId,
            status: status ?? this.status,
            type: type ?? this.type,
            likeCount: likeCount ?? this.likeCount,
            user: user ?? this.user,
        );

    factory Data.fromRawJson(String str) => Data.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory Data.fromJson(Map<String, dynamic> json) => Data(
        postId: json["post_id"],
        userId: json["user_id"],
        status: json["status"],
        type: json["type"],
        likeCount: json["like_count"],
        user: json["user"] == null ? null : User.fromJson(json["user"]),
    );

    Map<String, dynamic> toJson() => {
        "post_id": postId,
        "user_id": userId,
        "status": status,
        "type": type,
        "like_count": likeCount,
        "user": user?.toJson(),
    };
}

class User {
    int? id;
    String? name;
    String? avatar;

    User({
        this.id,
        this.name,
        this.avatar,
    });

    User copyWith({
        int? id,
        String? name,
        String? avatar,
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
