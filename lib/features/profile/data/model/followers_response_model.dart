import 'dart:convert';

class FollowersResponseModel {
    bool? success;
    String? message;
    Data? data;
    int? code;

    FollowersResponseModel({
        this.success,
        this.message,
        this.data,
        this.code,
    });

    FollowersResponseModel copyWith({
        bool? success,
        String? message,
        Data? data,
        int? code,
    }) => 
        FollowersResponseModel(
            success: success ?? this.success,
            message: message ?? this.message,
            data: data ?? this.data,
            code: code ?? this.code,
        );

    factory FollowersResponseModel.fromRawJson(String str) => FollowersResponseModel.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory FollowersResponseModel.fromJson(Map<String, dynamic> json) => FollowersResponseModel(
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
    List<Follower>? followers;
    Pagination? pagination;

    Data({
        this.count,
        this.followers,
        this.pagination,
    });

    Data copyWith({
        int? count,
        List<Follower>? followers,
        Pagination? pagination,
    }) => 
        Data(
            count: count ?? this.count,
            followers: followers ?? this.followers,
            pagination: pagination ?? this.pagination,
        );

    factory Data.fromRawJson(String str) => Data.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory Data.fromJson(Map<String, dynamic> json) => Data(
        count: json["count"],
        followers: json["followers"] == null ? [] : List<Follower>.from(json["followers"]!.map((x) => Follower.fromJson(x))),
        pagination: json["pagination"] == null ? null : Pagination.fromJson(json["pagination"]),
    );

    Map<String, dynamic> toJson() => {
        "count": count,
        "followers": followers == null ? [] : List<dynamic>.from(followers!.map((x) => x.toJson())),
        "pagination": pagination?.toJson(),
    };
}

class Follower {
    int? id;
    String? name;
    dynamic avatar;

    Follower({
        this.id,
        this.name,
        this.avatar,
    });

    Follower copyWith({
        int? id,
        String? name,
        dynamic avatar,
    }) => 
        Follower(
            id: id ?? this.id,
            name: name ?? this.name,
            avatar: avatar ?? this.avatar,
        );

    factory Follower.fromRawJson(String str) => Follower.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory Follower.fromJson(Map<String, dynamic> json) => Follower(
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
