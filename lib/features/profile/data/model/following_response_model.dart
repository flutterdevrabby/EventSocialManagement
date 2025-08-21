import 'dart:convert';

class FollowingResponseModel {
    bool? success;
    String? message;
    Data? data;
    int? code;

    FollowingResponseModel({
        this.success,
        this.message,
        this.data,
        this.code,
    });

    FollowingResponseModel copyWith({
        bool? success,
        String? message,
        Data? data,
        int? code,
    }) => 
        FollowingResponseModel(
            success: success ?? this.success,
            message: message ?? this.message,
            data: data ?? this.data,
            code: code ?? this.code,
        );

    factory FollowingResponseModel.fromRawJson(String str) => FollowingResponseModel.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory FollowingResponseModel.fromJson(Map<String, dynamic> json) => FollowingResponseModel(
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
    int? count;
    List<Following>? followings;
    Pagination? pagination;

    Data({
        this.count,
        this.followings,
        this.pagination,
    });

    Data copyWith({
        int? count,
        List<Following>? followings,
        Pagination? pagination,
    }) => 
        Data(
            count: count ?? this.count,
            followings: followings ?? this.followings,
            pagination: pagination ?? this.pagination,
        );

    factory Data.fromRawJson(String str) => Data.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory Data.fromJson(Map<String, dynamic> json) => Data(
        count: json["count"],
        followings: json["followings"] == null ? [] : List<Following>.from(json["followings"]!.map((x) => Following.fromJson(x))),
        pagination: json["pagination"] == null ? null : Pagination.fromJson(json["pagination"]),
    );

    Map<String, dynamic> toJson() => {
        "count": count,
        "followings": followings == null ? [] : List<dynamic>.from(followings!.map((x) => x.toJson())),
        "pagination": pagination?.toJson(),
    };
}

class Following {
    int? id;
    String? name;
    dynamic avatar;

    Following({
        this.id,
        this.name,
        this.avatar,
    });

    Following copyWith({
        int? id,
        String? name,
        dynamic avatar,
    }) => 
        Following(
            id: id ?? this.id,
            name: name ?? this.name,
            avatar: avatar ?? this.avatar,
        );

    factory Following.fromRawJson(String str) => Following.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory Following.fromJson(Map<String, dynamic> json) => Following(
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
