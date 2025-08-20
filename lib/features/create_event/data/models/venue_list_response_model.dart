import 'dart:convert';

class VenueListResponseModel {
    bool? success;
    String? message;
    List<Datum>? data;
    int? code;

    VenueListResponseModel({
        this.success,
        this.message,
        this.data,
        this.code,
    });

    VenueListResponseModel copyWith({
        bool? success,
        String? message,
        List<Datum>? data,
        int? code,
    }) => 
        VenueListResponseModel(
            success: success ?? this.success,
            message: message ?? this.message,
            data: data ?? this.data,
            code: code ?? this.code,
        );

    factory VenueListResponseModel.fromRawJson(String str) => VenueListResponseModel.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory VenueListResponseModel.fromJson(Map<String, dynamic> json) => VenueListResponseModel(
        success: json["success"],
        message: json["message"],
        data: json["data"] == null ? [] : List<Datum>.from(json["data"]!.map((x) => Datum.fromJson(x))),
        code: json["code"],
    );

    Map<String, dynamic> toJson() => {
        "success": success,
        "message": message,
        "data": data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson())),
        "code": code,
    };
}

class Datum {
    int? id;
    String? title;
    String? location;
    double? latitude;
    double? longitude;

    Datum({
        this.id,
        this.title,
        this.location,
        this.latitude,
        this.longitude,
    });

    Datum copyWith({
        int? id,
        String? title,
        String? location,
        double? latitude,
        double? longitude,
    }) => 
        Datum(
            id: id ?? this.id,
            title: title ?? this.title,
            location: location ?? this.location,
            latitude: latitude ?? this.latitude,
            longitude: longitude ?? this.longitude,
        );

    factory Datum.fromRawJson(String str) => Datum.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory Datum.fromJson(Map<String, dynamic> json) => Datum(
        id: json["id"],
        title: json["title"],
        location: json["location"],
        latitude: json["latitude"]?.toDouble(),
        longitude: json["longitude"]?.toDouble(),
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "title": title,
        "location": location,
        "latitude": latitude,
        "longitude": longitude,
    };
}
