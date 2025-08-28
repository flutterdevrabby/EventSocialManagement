import 'dart:convert';

class FeedAllCommentsResponseModel {
    bool? success;
    String? message;
    List<Datum>? data;
    int? code;

    FeedAllCommentsResponseModel({
        this.success,
        this.message,
        this.data,
        this.code,
    });

    FeedAllCommentsResponseModel copyWith({
        bool? success,
        String? message,
        List<Datum>? data,
        int? code,
    }) => 
        FeedAllCommentsResponseModel(
            success: success ?? this.success,
            message: message ?? this.message,
            data: data ?? this.data,
            code: code ?? this.code,
        );

    factory FeedAllCommentsResponseModel.fromRawJson(String str) => FeedAllCommentsResponseModel.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory FeedAllCommentsResponseModel.fromJson(Map<String, dynamic> json) => FeedAllCommentsResponseModel(
        success: json["success"],
        message: json["message"],
        data: json["data"] == null ? [] : List<Datum>.from(json["data"]!.map((x) => Datum.fromJson(x))),
        code: json["code"],
    );

    Map<String, dynamic> toJson() => {
        "success": success,
        "message": message,
        "data": data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson())),
        "code": code,
    };
}

class Datum {
    int? id;
    String? comment;
    String? createdAt;
    User? user;
    List<Reply>? replies;

    Datum({
        this.id,
        this.comment,
        this.createdAt,
        this.user,
        this.replies,
    });

    Datum copyWith({
        int? id,
        String? comment,
        String? createdAt,
        User? user,
        List<Reply>? replies,
    }) => 
        Datum(
            id: id ?? this.id,
            comment: comment ?? this.comment,
            createdAt: createdAt ?? this.createdAt,
            user: user ?? this.user,
            replies: replies ?? this.replies,
        );

    factory Datum.fromRawJson(String str) => Datum.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory Datum.fromJson(Map<String, dynamic> json) => Datum(
        id: json["id"],
        comment: json["comment"],
        createdAt: json["created_at"],
        user: json["user"] == null ? null : User.fromJson(json["user"]),
        replies: json["replies"] == null ? [] : List<Reply>.from(json["replies"]!.map((x) => Reply.fromJson(x))),
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "comment": comment,
        "created_at": createdAt,
        "user": user?.toJson(),
        "replies": replies == null ? [] : List<dynamic>.from(replies!.map((x) => x.toJson())),
    };
}

class Reply {
    int? id;
    String? comment;
    String? createdAt;
    User? user;

    Reply({
        this.id,
        this.comment,
        this.createdAt,
        this.user,
    });

    Reply copyWith({
        int? id,
        String? comment,
        String? createdAt,
        User? user,
    }) => 
        Reply(
            id: id ?? this.id,
            comment: comment ?? this.comment,
            createdAt: createdAt ?? this.createdAt,
            user: user ?? this.user,
        );

    factory Reply.fromRawJson(String str) => Reply.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory Reply.fromJson(Map<String, dynamic> json) => Reply(
        id: json["id"],
        comment: json["comment"],
        createdAt: json["created_at"],
        user: json["user"] == null ? null : User.fromJson(json["user"]),
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "comment": comment,
        "created_at": createdAt,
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
