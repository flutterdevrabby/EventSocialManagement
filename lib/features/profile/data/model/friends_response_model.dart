import 'dart:convert';

class FriendsResponseModel {
    bool? success;
    String? message;
    Data? data;
    int? code;

    FriendsResponseModel({
        this.success,
        this.message,
        this.data,
        this.code,
    });

    FriendsResponseModel copyWith({
        bool? success,
        String? message,
        Data? data,
        int? code,
    }) => 
        FriendsResponseModel(
            success: success ?? this.success,
            message: message ?? this.message,
            data: data ?? this.data,
            code: code ?? this.code,
        );

    factory FriendsResponseModel.fromRawJson(String str) => FriendsResponseModel.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory FriendsResponseModel.fromJson(Map<String, dynamic> json) => FriendsResponseModel(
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
    List<Friend>? friends;
    Pagination? pagination;

    Data({
        this.count,
        this.friends,
        this.pagination,
    });

    Data copyWith({
        int? count,
        List<Friend>? friends,
        Pagination? pagination,
    }) => 
        Data(
            count: count ?? this.count,
            friends: friends ?? this.friends,
            pagination: pagination ?? this.pagination,
        );

    factory Data.fromRawJson(String str) => Data.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory Data.fromJson(Map<String, dynamic> json) => Data(
        count: json["count"],
        friends: json["friends"] == null ? [] : List<Friend>.from(json["friends"]!.map((x) => Friend.fromJson(x))),
        pagination: json["pagination"] == null ? null : Pagination.fromJson(json["pagination"]),
    );

    Map<String, dynamic> toJson() => {
        "count": count,
        "friends": friends == null ? [] : List<dynamic>.from(friends!.map((x) => x.toJson())),
        "pagination": pagination?.toJson(),
    };
}

class Friend {
    int? id;
    String? name;
    dynamic avatar;

    Friend({
        this.id,
        this.name,
        this.avatar,
    });

    Friend copyWith({
        int? id,
        String? name,
        dynamic avatar,
    }) => 
        Friend(
            id: id ?? this.id,
            name: name ?? this.name,
            avatar: avatar ?? this.avatar,
        );

    factory Friend.fromRawJson(String str) => Friend.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory Friend.fromJson(Map<String, dynamic> json) => Friend(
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
