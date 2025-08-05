import 'dart:convert';

class ForgetPasswordResendResponseModel {
    bool? success;
    String? message;
    Data? data;
    int? code;

    ForgetPasswordResendResponseModel({
        this.success,
        this.message,
        this.data,
        this.code,
    });

    ForgetPasswordResendResponseModel copyWith({
        bool? success,
        String? message,
        Data? data,
        int? code,
    }) => 
        ForgetPasswordResendResponseModel(
            success: success ?? this.success,
            message: message ?? this.message,
            data: data ?? this.data,
            code: code ?? this.code,
        );

    factory ForgetPasswordResendResponseModel.fromRawJson(String str) => ForgetPasswordResendResponseModel.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory ForgetPasswordResendResponseModel.fromJson(Map<String, dynamic> json) => ForgetPasswordResendResponseModel(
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
    int? otp;

    Data({
        this.otp,
    });

    Data copyWith({
        int? otp,
    }) => 
        Data(
            otp: otp ?? this.otp,
        );

    factory Data.fromRawJson(String str) => Data.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory Data.fromJson(Map<String, dynamic> json) => Data(
        otp: json["otp"],
    );

    Map<String, dynamic> toJson() => {
        "otp": otp,
    };
}
