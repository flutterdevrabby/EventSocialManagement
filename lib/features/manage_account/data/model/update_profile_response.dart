import 'dart:convert';

class UpdateProfileResponseModel {
    bool? success;
    String? message;
    Data? data;
    int? code;

    UpdateProfileResponseModel({
        this.success,
        this.message,
        this.data,
        this.code,
    });

    UpdateProfileResponseModel copyWith({
        bool? success,
        String? message,
        Data? data,
        int? code,
    }) => 
        UpdateProfileResponseModel(
            success: success ?? this.success,
            message: message ?? this.message,
            data: data ?? this.data,
            code: code ?? this.code,
        );

    factory UpdateProfileResponseModel.fromRawJson(String str) => UpdateProfileResponseModel.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory UpdateProfileResponseModel.fromJson(Map<String, dynamic> json) => UpdateProfileResponseModel(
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
    String? profession;
    String? gender;
    String? age;
    String? avatar;
    String? address;
    String? country;
    String? city;
    String? state;
    Location? location;
    int? getNotification;
    String? createdAt;

    Data({
        this.id,
        this.fName,
        this.lName,
        this.email,
        this.role,
        this.profession,
        this.gender,
        this.age,
        this.avatar,
        this.address,
        this.country,
        this.city,
        this.state,
        this.location,
        this.getNotification,
        this.createdAt,
    });

    Data copyWith({
        int? id,
        String? fName,
        String? lName,
        String? email,
        String? role,
        String? profession,
        String? gender,
        String? age,
        String? avatar,
        String? address,
        String? country,
        String? city,
        String? state,
        Location? location,
        int? getNotification,
        String? createdAt,
    }) => 
        Data(
            id: id ?? this.id,
            fName: fName ?? this.fName,
            lName: lName ?? this.lName,
            email: email ?? this.email,
            role: role ?? this.role,
            profession: profession ?? this.profession,
            gender: gender ?? this.gender,
            age: age ?? this.age,
            avatar: avatar ?? this.avatar,
            address: address ?? this.address,
            country: country ?? this.country,
            city: city ?? this.city,
            state: state ?? this.state,
            location: location ?? this.location,
            getNotification: getNotification ?? this.getNotification,
            createdAt: createdAt ?? this.createdAt,
        );

    factory Data.fromRawJson(String str) => Data.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory Data.fromJson(Map<String, dynamic> json) => Data(
        id: json["id"],
        fName: json["f_name"],
        lName: json["l_name"],
        email: json["email"],
        role: json["role"],
        profession: json["profession"],
        gender: json["gender"],
        age: json["age"],
        avatar: json["avatar"],
        address: json["address"],
        country: json["country"],
        city: json["city"],
        state: json["state"],
        location: json["location"] == null ? null : Location.fromJson(json["location"]),
        getNotification: json["get_notification"],
        createdAt: json["created_at"],
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "f_name": fName,
        "l_name": lName,
        "email": email,
        "role": role,
        "profession": profession,
        "gender": gender,
        "age": age,
        "avatar": avatar,
        "address": address,
        "country": country,
        "city": city,
        "state": state,
        "location": location?.toJson(),
        "get_notification": getNotification,
        "created_at": createdAt,
    };
}

class Location {
    String? latitude;
    String? longitude;

    Location({
        this.latitude,
        this.longitude,
    });

    Location copyWith({
        String? latitude,
        String? longitude,
    }) => 
        Location(
            latitude: latitude ?? this.latitude,
            longitude: longitude ?? this.longitude,
        );

    factory Location.fromRawJson(String str) => Location.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory Location.fromJson(Map<String, dynamic> json) => Location(
        latitude: json["latitude"],
        longitude: json["longitude"],
    );

    Map<String, dynamic> toJson() => {
        "latitude": latitude,
        "longitude": longitude,
    };
}
