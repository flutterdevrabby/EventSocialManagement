import 'dart:convert';

class ForgetPasswordResponseModel {
    bool? success;
    String? message;
    Data? data;
    int? code;

    ForgetPasswordResponseModel({
        this.success,
        this.message,
        this.data,
        this.code,
    });

    ForgetPasswordResponseModel copyWith({
        bool? success,
        String? message,
        Data? data,
        int? code,
    }) => 
        ForgetPasswordResponseModel(
            success: success ?? this.success,
            message: message ?? this.message,
            data: data ?? this.data,
            code: code ?? this.code,
        );

    factory ForgetPasswordResponseModel.fromRawJson(String str) => ForgetPasswordResponseModel.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory ForgetPasswordResponseModel.fromJson(Map<String, dynamic> json) => ForgetPasswordResponseModel(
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
    String? email;
    int? otp;

    Data({
        this.email,
        this.otp,
    });

    Data copyWith({
        String? email,
        int? otp,
    }) => 
        Data(
            email: email ?? this.email,
            otp: otp ?? this.otp,
        );

    factory Data.fromRawJson(String str) => Data.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory Data.fromJson(Map<String, dynamic> json) => Data(
        email: json["email"],
        otp: json["otp"],
    );

    Map<String, dynamic> toJson() => {
        "email": email,
        "otp": otp,
    };
}
