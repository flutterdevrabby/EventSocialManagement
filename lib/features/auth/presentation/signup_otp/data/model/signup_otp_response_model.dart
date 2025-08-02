import 'dart:convert';

class SignupOtpResponseModel {
  bool? success;
  String? message;
  Data? data;
  int? code;

  SignupOtpResponseModel({this.success, this.message, this.data, this.code});

  SignupOtpResponseModel copyWith({
    bool? success,
    String? message,
    Data? data,
    int? code,
  }) => SignupOtpResponseModel(
    success: success ?? this.success,
    message: message ?? this.message,
    data: data ?? this.data,
    code: code ?? this.code,
  );

  factory SignupOtpResponseModel.fromRawJson(String str) =>
      SignupOtpResponseModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory SignupOtpResponseModel.fromJson(Map<String, dynamic> json) =>
      SignupOtpResponseModel(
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
  String? fName;
  String? lName;
  String? email;
  String? role;
  bool? isOtpVerified;
  String? token;

  Data({
    this.id,
    this.fName,
    this.lName,
    this.email,
    this.role,
    this.isOtpVerified,
    this.token,
  });

  Data copyWith({
    int? id,
    String? fName,
    String? lName,
    String? email,
    String? role,
    bool? isOtpVerified,
    String? token,
  }) => Data(
    id: id ?? this.id,
    fName: fName ?? this.fName,
    lName: lName ?? this.lName,
    email: email ?? this.email,
    role: role ?? this.role,
    isOtpVerified: isOtpVerified ?? this.isOtpVerified,
    token: token ?? this.token,
  );

  factory Data.fromRawJson(String str) => Data.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    id: json["id"],
    fName: json["f_name"],
    lName: json["l_name"],
    email: json["email"],
    role: json["role"],
    isOtpVerified: json["is_otp_verified"],
    token: json["token"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "f_name": fName,
    "l_name": lName,
    "email": email,
    "role": role,
    "is_otp_verified": isOtpVerified,
    "token": token,
  };
}
