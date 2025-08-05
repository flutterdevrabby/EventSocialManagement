import 'dart:convert';

class ResetPasswordResponseModel {
    bool? success;
    String? message;
    List<dynamic>? data;
    int? code;

    ResetPasswordResponseModel({
        this.success,
        this.message,
        this.data,
        this.code,
    });

    ResetPasswordResponseModel copyWith({
        bool? success,
        String? message,
        List<dynamic>? data,
        int? code,
    }) => 
        ResetPasswordResponseModel(
            success: success ?? this.success,
            message: message ?? this.message,
            data: data ?? this.data,
            code: code ?? this.code,
        );

    factory ResetPasswordResponseModel.fromRawJson(String str) => ResetPasswordResponseModel.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory ResetPasswordResponseModel.fromJson(Map<String, dynamic> json) => ResetPasswordResponseModel(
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
