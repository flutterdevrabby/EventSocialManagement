import 'dart:convert';

class AllUserResponseModel {
    bool? success;
    String? message;
    Data? data;
    int? code;

    AllUserResponseModel({
        this.success,
        this.message,
        this.data,
        this.code,
    });

    AllUserResponseModel copyWith({
        bool? success,
        String? message,
        Data? data,
        int? code,
    }) => 
        AllUserResponseModel(
            success: success ?? this.success,
            message: message ?? this.message,
            data: data ?? this.data,
            code: code ?? this.code,
        );

    factory AllUserResponseModel.fromRawJson(String str) => AllUserResponseModel.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory AllUserResponseModel.fromJson(Map<String, dynamic> json) => AllUserResponseModel(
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
    List<Post>? posts;
    Pagination? pagination;

    Data({
        this.posts,
        this.pagination,
    });

    Data copyWith({
        List<Post>? posts,
        Pagination? pagination,
    }) => 
        Data(
            posts: posts ?? this.posts,
            pagination: pagination ?? this.pagination,
        );

    factory Data.fromRawJson(String str) => Data.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory Data.fromJson(Map<String, dynamic> json) => Data(
        posts: json["posts"] == null ? [] : List<Post>.from(json["posts"]!.map((x) => Post.fromJson(x))),
        pagination: json["pagination"] == null ? null : Pagination.fromJson(json["pagination"]),
    );

    Map<String, dynamic> toJson() => {
        "posts": posts == null ? [] : List<dynamic>.from(posts!.map((x) => x.toJson())),
        "pagination": pagination?.toJson(),
    };
}

class Pagination {
    int? total;
    int? currentPage;
    int? lastPage;
    int? perPage;

    Pagination({
        this.total,
        this.currentPage,
        this.lastPage,
        this.perPage,
    });

    Pagination copyWith({
        int? total,
        int? currentPage,
        int? lastPage,
        int? perPage,
    }) => 
        Pagination(
            total: total ?? this.total,
            currentPage: currentPage ?? this.currentPage,
            lastPage: lastPage ?? this.lastPage,
            perPage: perPage ?? this.perPage,
        );

    factory Pagination.fromRawJson(String str) => Pagination.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory Pagination.fromJson(Map<String, dynamic> json) => Pagination(
        total: json["total"],
        currentPage: json["current_page"],
        lastPage: json["last_page"],
        perPage: json["per_page"],
    );

    Map<String, dynamic> toJson() => {
        "total": total,
        "current_page": currentPage,
        "last_page": lastPage,
        "per_page": perPage,
    };
}

class Post {
    int? id;
    int? userId;
    String? content;
    int? likeCount;
    int? commentCount;
    int? shareCount;
    bool? isLiked;
    bool? isMyPost;
    List<String>? media;
    List<String>? hashtags;
    String? createdAt;
    String? updatedAt;
    User? user;

    Post({
        this.id,
        this.userId,
        this.content,
        this.likeCount,
        this.commentCount,
        this.shareCount,
        this.isLiked,
        this.isMyPost,
        this.media,
        this.hashtags,
        this.createdAt,
        this.updatedAt,
        this.user,
    });

    Post copyWith({
        int? id,
        int? userId,
        String? content,
        int? likeCount,
        int? commentCount,
        int? shareCount,
        bool? isLiked,
        bool? isMyPost,
        List<String>? media,
        List<String>? hashtags,
        String? createdAt,
        String? updatedAt,
        User? user,
    }) => 
        Post(
            id: id ?? this.id,
            userId: userId ?? this.userId,
            content: content ?? this.content,
            likeCount: likeCount ?? this.likeCount,
            commentCount: commentCount ?? this.commentCount,
            shareCount: shareCount ?? this.shareCount,
            isLiked: isLiked ?? this.isLiked,
            isMyPost: isMyPost ?? this.isMyPost,
            media: media ?? this.media,
            hashtags: hashtags ?? this.hashtags,
            createdAt: createdAt ?? this.createdAt,
            updatedAt: updatedAt ?? this.updatedAt,
            user: user ?? this.user,
        );

    factory Post.fromRawJson(String str) => Post.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory Post.fromJson(Map<String, dynamic> json) => Post(
        id: json["id"],
        userId: json["user_id"],
        content: json["content"],
        likeCount: json["like_count"],
        commentCount: json["comment_count"],
        shareCount: json["share_count"],
        isLiked: json["is_liked"],
        isMyPost: json["is_my_post"],
        media: json["media"] == null ? [] : List<String>.from(json["media"]!.map((x) => x)),
        hashtags: json["hashtags"] == null ? [] : List<String>.from(json["hashtags"]!.map((x) => x)),
        createdAt: json["created_at"],
        updatedAt: json["updated_at"],
        user: json["user"] == null ? null : User.fromJson(json["user"]),
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "user_id": userId,
        "content": content,
        "like_count": likeCount,
        "comment_count": commentCount,
        "share_count": shareCount,
        "is_liked": isLiked,
        "is_my_post": isMyPost,
        "media": media == null ? [] : List<dynamic>.from(media!.map((x) => x)),
        "hashtags": hashtags == null ? [] : List<dynamic>.from(hashtags!.map((x) => x)),
        "created_at": createdAt,
        "updated_at": updatedAt,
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
