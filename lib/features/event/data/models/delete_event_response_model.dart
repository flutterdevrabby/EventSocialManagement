import 'dart:convert';

class DeleteEventResponseModel {
    bool? success;
    String? message;
    List<dynamic>? data;
    int? code;

    DeleteEventResponseModel({
        this.success,
        this.message,
        this.data,
        this.code,
    });

    DeleteEventResponseModel copyWith({
        bool? success,
        String? message,
        List<dynamic>? data,
        int? code,
    }) => 
        DeleteEventResponseModel(
            success: success ?? this.success,
            message: message ?? this.message,
            data: data ?? this.data,
            code: code ?? this.code,
        );

    factory DeleteEventResponseModel.fromRawJson(String str) => DeleteEventResponseModel.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory DeleteEventResponseModel.fromJson(Map<String, dynamic> json) => DeleteEventResponseModel(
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
