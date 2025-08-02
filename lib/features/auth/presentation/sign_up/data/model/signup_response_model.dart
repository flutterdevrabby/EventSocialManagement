import 'dart:convert';

class SignupResponseModel {
    bool? success;
    String? message;
    Data? data;
    int? code;

    SignupResponseModel({
        this.success,
        this.message,
        this.data,
        this.code,
    });

    SignupResponseModel copyWith({
        bool? success,
        String? message,
        Data? data,
        int? code,
    }) => 
        SignupResponseModel(
            success: success ?? this.success,
            message: message ?? this.message,
            data: data ?? this.data,
            code: code ?? this.code,
        );

    factory SignupResponseModel.fromRawJson(String str) => SignupResponseModel.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory SignupResponseModel.fromJson(Map<String, dynamic> json) => SignupResponseModel(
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
    String? message;
    String? fName;
    String? lName;
    String? email;
    int? otp;

    Data({
        this.message,
        this.fName,
        this.lName,
        this.email,
        this.otp,
    });

    Data copyWith({
        String? message,
        String? fName,
        String? lName,
        String? email,
        int? otp,
    }) => 
        Data(
            message: message ?? this.message,
            fName: fName ?? this.fName,
            lName: lName ?? this.lName,
            email: email ?? this.email,
            otp: otp ?? this.otp,
        );

    factory Data.fromRawJson(String str) => Data.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory Data.fromJson(Map<String, dynamic> json) => Data(
        message: json["message"],
        fName: json["f_name"],
        lName: json["l_name"],
        email: json["email"],
        otp: json["otp"],
    );

    Map<String, dynamic> toJson() => {
        "message": message,
        "f_name": fName,
        "l_name": lName,
        "email": email,
        "otp": otp,
    };
}
