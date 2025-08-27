import 'dart:convert';

class LocationPreferencesResponseModel {
    bool? success;
    String? message;
    Data? data;
    int? code;

    LocationPreferencesResponseModel({
        this.success,
        this.message,
        this.data,
        this.code,
    });

    LocationPreferencesResponseModel copyWith({
        bool? success,
        String? message,
        Data? data,
        int? code,
    }) => 
        LocationPreferencesResponseModel(
            success: success ?? this.success,
            message: message ?? this.message,
            data: data ?? this.data,
            code: code ?? this.code,
        );

    factory LocationPreferencesResponseModel.fromRawJson(String str) => LocationPreferencesResponseModel.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory LocationPreferencesResponseModel.fromJson(Map<String, dynamic> json) => LocationPreferencesResponseModel(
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
    String? address;
    String? city;
    String? state;
    String? zipCode;
    String? latitude;
    String? longitude;

    Data({
        this.address,
        this.city,
        this.state,
        this.zipCode,
        this.latitude,
        this.longitude,
    });

    Data copyWith({
        String? address,
        String? city,
        String? state,
        String? zipCode,
        String? latitude,
        String? longitude,
    }) => 
        Data(
            address: address ?? this.address,
            city: city ?? this.city,
            state: state ?? this.state,
            zipCode: zipCode ?? this.zipCode,
            latitude: latitude ?? this.latitude,
            longitude: longitude ?? this.longitude,
        );

    factory Data.fromRawJson(String str) => Data.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory Data.fromJson(Map<String, dynamic> json) => Data(
        address: json["address"],
        city: json["city"],
        state: json["state"],
        zipCode: json["zip_code"],
        latitude: json["latitude"],
        longitude: json["longitude"],
    );

    Map<String, dynamic> toJson() => {
        "address": address,
        "city": city,
        "state": state,
        "zip_code": zipCode,
        "latitude": latitude,
        "longitude": longitude,
    };
}
