import 'dart:convert';

class PostDeleteResponseModel {
    bool? success;
    String? message;
    List<dynamic>? data;
    int? code;

    PostDeleteResponseModel({
        this.success,
        this.message,
        this.data,
        this.code,
    });

    PostDeleteResponseModel copyWith({
        bool? success,
        String? message,
        List<dynamic>? data,
        int? code,
    }) => 
        PostDeleteResponseModel(
            success: success ?? this.success,
            message: message ?? this.message,
            data: data ?? this.data,
            code: code ?? this.code,
        );

    factory PostDeleteResponseModel.fromRawJson(String str) => PostDeleteResponseModel.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory PostDeleteResponseModel.fromJson(Map<String, dynamic> json) => PostDeleteResponseModel(
        success: json["success"],
        message: json["message"],
        data: json["data"] == null ? [] : List<dynamic>.from(json["data"]!.map((x) => x)),
        code: json["code"],
    );

    Map<String, dynamic> toJson() => {
        "success": success,
        "message": message,
        "data": data == null ? [] : List<dynamic>.from(data!.map((x) => x)),
        "code": code,
    };
}
