import 'dart:convert';

class GalleryResponseModel {
    bool? success;
    String? message;
    Data? data;
    int? code;

    GalleryResponseModel({
        this.success,
        this.message,
        this.data,
        this.code,
    });

    GalleryResponseModel copyWith({
        bool? success,
        String? message,
        Data? data,
        int? code,
    }) => 
        GalleryResponseModel(
            success: success ?? this.success,
            message: message ?? this.message,
            data: data ?? this.data,
            code: code ?? this.code,
        );

    factory GalleryResponseModel.fromRawJson(String str) => GalleryResponseModel.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory GalleryResponseModel.fromJson(Map<String, dynamic> json) => GalleryResponseModel(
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
    List<Images>? images;
    Pagination? pagination;

    Data({
        this.images,
        this.pagination,
    });

    Data copyWith({
        List<Images>? images,
        Pagination? pagination,
    }) => 
        Data(
            images: images ?? this.images,
            pagination: pagination ?? this.pagination,
        );

    factory Data.fromRawJson(String str) => Data.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory Data.fromJson(Map<String, dynamic> json) => Data(
        images: json["images"] == null ? [] : List<Images>.from(json["images"]!.map((x) => Images.fromJson(x))),
        pagination: json["pagination"] == null ? null : Pagination.fromJson(json["pagination"]),
    );

    Map<String, dynamic> toJson() => {
        "images": images == null ? [] : List<dynamic>.from(images!.map((x) => x.toJson())),
        "pagination": pagination?.toJson(),
    };
}

class Images {
    int? id;
    int? postId;
    String? imagePath;
    String? type;

    Images({
        this.id,
        this.postId,
        this.imagePath,
        this.type,
    });

    Images copyWith({
        int? id,
        int? postId,
        String? imagePath,
        String? type,
    }) => 
        Images(
            id: id ?? this.id,
            postId: postId ?? this.postId,
            imagePath: imagePath ?? this.imagePath,
            type: type ?? this.type,
        );

    factory Images.fromRawJson(String str) => Images.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory Images.fromJson(Map<String, dynamic> json) => Images(
        id: json["id"],
        postId: json["post_id"],
        imagePath: json["image_path"],
        type: json["type"],
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "post_id": postId,
        "image_path": imagePath,
        "type": type,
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
