import 'dart:convert';

class FeedAllLikeResponseModel {
    bool? success;
    String? message;
    List<Datum>? data;
    int? code;

    FeedAllLikeResponseModel({
        this.success,
        this.message,
        this.data,
        this.code,
    });

    FeedAllLikeResponseModel copyWith({
        bool? success,
        String? message,
        List<Datum>? data,
        int? code,
    }) => 
        FeedAllLikeResponseModel(
            success: success ?? this.success,
            message: message ?? this.message,
            data: data ?? this.data,
            code: code ?? this.code,
        );

    factory FeedAllLikeResponseModel.fromRawJson(String str) => FeedAllLikeResponseModel.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory FeedAllLikeResponseModel.fromJson(Map<String, dynamic> json) => FeedAllLikeResponseModel(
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
    String? name;
    String? avatar;

    Datum({
        this.id,
        this.name,
        this.avatar,
    });

    Datum copyWith({
        int? id,
        String? name,
        String? avatar,
    }) => 
        Datum(
            id: id ?? this.id,
            name: name ?? this.name,
            avatar: avatar ?? this.avatar,
        );

    factory Datum.fromRawJson(String str) => Datum.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory Datum.fromJson(Map<String, dynamic> json) => Datum(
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
