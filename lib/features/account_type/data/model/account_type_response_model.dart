import 'dart:convert';

class AccountTypeResponseModel {
    bool? success;
    String? message;
    Data? data;
    int? code;

    AccountTypeResponseModel({
        this.success,
        this.message,
        this.data,
        this.code,
    });

    AccountTypeResponseModel copyWith({
        bool? success,
        String? message,
        Data? data,
        int? code,
    }) => 
        AccountTypeResponseModel(
            success: success ?? this.success,
            message: message ?? this.message,
            data: data ?? this.data,
            code: code ?? this.code,
        );

    factory AccountTypeResponseModel.fromRawJson(String str) => AccountTypeResponseModel.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory AccountTypeResponseModel.fromJson(Map<String, dynamic> json) => AccountTypeResponseModel(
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
    int? id;
    String? role;

    Data({
        this.id,
        this.role,
    });

    Data copyWith({
        int? id,
        String? role,
    }) => 
        Data(
            id: id ?? this.id,
            role: role ?? this.role,
        );

    factory Data.fromRawJson(String str) => Data.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory Data.fromJson(Map<String, dynamic> json) => Data(
        id: json["id"],
        role: json["role"],
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "role": role,
    };
}
