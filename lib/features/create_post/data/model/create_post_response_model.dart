import 'dart:convert';

class CreatePostResponseModel {
    bool? success;
    String? message;
    Data? data;
    int? code;

    CreatePostResponseModel({
        this.success,
        this.message,
        this.data,
        this.code,
    });

    CreatePostResponseModel copyWith({
        bool? success,
        String? message,
        Data? data,
        int? code,
    }) => 
        CreatePostResponseModel(
            success: success ?? this.success,
            message: message ?? this.message,
            data: data ?? this.data,
            code: code ?? this.code,
        );

    factory CreatePostResponseModel.fromRawJson(String str) => CreatePostResponseModel.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory CreatePostResponseModel.fromJson(Map<String, dynamic> json) => CreatePostResponseModel(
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
    int? userId;
    String? content;
    dynamic likeCount;
    dynamic commentCount;
    dynamic shareCount;
    List<String>? images;
    List<dynamic>? videos;
    List<dynamic>? hashtags;
    DateTime? createdAt;
    DateTime? updatedAt;
    User? user;

    Data({
        this.id,
        this.userId,
        this.content,
        this.likeCount,
        this.commentCount,
        this.shareCount,
        this.images,
        this.videos,
        this.hashtags,
        this.createdAt,
        this.updatedAt,
        this.user,
    });

    Data copyWith({
        int? id,
        int? userId,
        String? content,
        dynamic likeCount,
        dynamic commentCount,
        dynamic shareCount,
        List<String>? images,
        List<dynamic>? videos,
        List<dynamic>? hashtags,
        DateTime? createdAt,
        DateTime? updatedAt,
        User? user,
    }) => 
        Data(
            id: id ?? this.id,
            userId: userId ?? this.userId,
            content: content ?? this.content,
            likeCount: likeCount ?? this.likeCount,
            commentCount: commentCount ?? this.commentCount,
            shareCount: shareCount ?? this.shareCount,
            images: images ?? this.images,
            videos: videos ?? this.videos,
            hashtags: hashtags ?? this.hashtags,
            createdAt: createdAt ?? this.createdAt,
            updatedAt: updatedAt ?? this.updatedAt,
            user: user ?? this.user,
        );

    factory Data.fromRawJson(String str) => Data.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory Data.fromJson(Map<String, dynamic> json) => Data(
        id: json["id"],
        userId: json["user_id"],
        content: json["content"],
        likeCount: json["like_count"],
        commentCount: json["comment_count"],
        shareCount: json["share_count"],
        images: json["images"] == null ? [] : List<String>.from(json["images"]!.map((x) => x)),
        videos: json["videos"] == null ? [] : List<dynamic>.from(json["videos"]!.map((x) => x)),
        hashtags: json["hashtags"] == null ? [] : List<dynamic>.from(json["hashtags"]!.map((x) => x)),
        createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
        updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
        user: json["user"] == null ? null : User.fromJson(json["user"]),
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "user_id": userId,
        "content": content,
        "like_count": likeCount,
        "comment_count": commentCount,
        "share_count": shareCount,
        "images": images == null ? [] : List<dynamic>.from(images!.map((x) => x)),
        "videos": videos == null ? [] : List<dynamic>.from(videos!.map((x) => x)),
        "hashtags": hashtags == null ? [] : List<dynamic>.from(hashtags!.map((x) => x)),
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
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
