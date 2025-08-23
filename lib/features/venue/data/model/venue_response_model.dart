import 'dart:convert';

class VenueResponseModel {
    bool? success;
    String? message;
    Data? data;
    int? code;

    VenueResponseModel({
        this.success,
        this.message,
        this.data,
        this.code,
    });

    VenueResponseModel copyWith({
        bool? success,
        String? message,
        Data? data,
        int? code,
    }) => 
        VenueResponseModel(
            success: success ?? this.success,
            message: message ?? this.message,
            data: data ?? this.data,
            code: code ?? this.code,
        );

    factory VenueResponseModel.fromRawJson(String str) => VenueResponseModel.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory VenueResponseModel.fromJson(Map<String, dynamic> json) => VenueResponseModel(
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
    List<Venue>? venues;
    Pagination? pagination;

    Data({
        this.venues,
        this.pagination,
    });

    Data copyWith({
        List<Venue>? venues,
        Pagination? pagination,
    }) => 
        Data(
            venues: venues ?? this.venues,
            pagination: pagination ?? this.pagination,
        );

    factory Data.fromRawJson(String str) => Data.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory Data.fromJson(Map<String, dynamic> json) => Data(
        venues: json["venues"] == null ? [] : List<Venue>.from(json["venues"]!.map((x) => Venue.fromJson(x))),
        pagination: json["pagination"] == null ? null : Pagination.fromJson(json["pagination"]),
    );

    Map<String, dynamic> toJson() => {
        "venues": venues == null ? [] : List<dynamic>.from(venues!.map((x) => x.toJson())),
        "pagination": pagination?.toJson(),
    };
}

class Pagination {
    int? total;
    int? currentPage;
    int? lastPage;
    int? perPage;

    Pagination({
        this.total,
        this.currentPage,
        this.lastPage,
        this.perPage,
    });

    Pagination copyWith({
        int? total,
        int? currentPage,
        int? lastPage,
        int? perPage,
    }) => 
        Pagination(
            total: total ?? this.total,
            currentPage: currentPage ?? this.currentPage,
            lastPage: lastPage ?? this.lastPage,
            perPage: perPage ?? this.perPage,
        );

    factory Pagination.fromRawJson(String str) => Pagination.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory Pagination.fromJson(Map<String, dynamic> json) => Pagination(
        total: json["total"],
        currentPage: json["current_page"],
        lastPage: json["last_page"],
        perPage: json["per_page"],
    );

    Map<String, dynamic> toJson() => {
        "total": total,
        "current_page": currentPage,
        "last_page": lastPage,
        "per_page": perPage,
    };
}

class Venue {
    int? id;
    String? title;
    int? capacity;
    String? location;
    double? latitude;
    double? longitude;
    DateTime? serviceStartTime;
    DateTime? serviceEndTime;
    double? ticketPrice;
    String? phone;
    String? email;
    int? status;
    DateTime? createdAt;
    Detail? detail;
    List<dynamic>? media;
    List<Review>? reviews;
    double? averageRating;
    int? reviewsCount;

    Venue({
        this.id,
        this.title,
        this.capacity,
        this.location,
        this.latitude,
        this.longitude,
        this.serviceStartTime,
        this.serviceEndTime,
        this.ticketPrice,
        this.phone,
        this.email,
        this.status,
        this.createdAt,
        this.detail,
        this.media,
        this.reviews,
        this.averageRating,
        this.reviewsCount,
    });

    Venue copyWith({
        int? id,
        String? title,
        int? capacity,
        String? location,
        double? latitude,
        double? longitude,
        DateTime? serviceStartTime,
        DateTime? serviceEndTime,
        double? ticketPrice,
        String? phone,
        String? email,
        int? status,
        DateTime? createdAt,
        Detail? detail,
        List<dynamic>? media,
        List<Review>? reviews,
        double? averageRating,
        int? reviewsCount,
    }) => 
        Venue(
            id: id ?? this.id,
            title: title ?? this.title,
            capacity: capacity ?? this.capacity,
            location: location ?? this.location,
            latitude: latitude ?? this.latitude,
            longitude: longitude ?? this.longitude,
            serviceStartTime: serviceStartTime ?? this.serviceStartTime,
            serviceEndTime: serviceEndTime ?? this.serviceEndTime,
            ticketPrice: ticketPrice ?? this.ticketPrice,
            phone: phone ?? this.phone,
            email: email ?? this.email,
            status: status ?? this.status,
            createdAt: createdAt ?? this.createdAt,
            detail: detail ?? this.detail,
            media: media ?? this.media,
            reviews: reviews ?? this.reviews,
            averageRating: averageRating ?? this.averageRating,
            reviewsCount: reviewsCount ?? this.reviewsCount,
        );

    factory Venue.fromRawJson(String str) => Venue.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory Venue.fromJson(Map<String, dynamic> json) => Venue(
        id: json["id"],
        title: json["title"],
        capacity: json["capacity"],
        location: json["location"],
        latitude: json["latitude"]?.toDouble(),
        longitude: json["longitude"]?.toDouble(),
        serviceStartTime: json["service_start_time"] == null ? null : DateTime.parse(json["service_start_time"]),
        serviceEndTime: json["service_end_time"] == null ? null : DateTime.parse(json["service_end_time"]),
        ticketPrice: json["ticket_price"]?.toDouble(),
        phone: json["phone"],
        email: json["email"],
        status: json["status"],
        createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
        detail: json["detail"] == null ? null : Detail.fromJson(json["detail"]),
        media: json["media"] == null ? [] : List<dynamic>.from(json["media"]!.map((x) => x)),
        reviews: json["reviews"] == null ? [] : List<Review>.from(json["reviews"]!.map((x) => Review.fromJson(x))),
        averageRating: json["average_rating"]?.toDouble(),
        reviewsCount: json["reviews_count"],
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "title": title,
        "capacity": capacity,
        "location": location,
        "latitude": latitude,
        "longitude": longitude,
        "service_start_time": serviceStartTime?.toIso8601String(),
        "service_end_time": serviceEndTime?.toIso8601String(),
        "ticket_price": ticketPrice,
        "phone": phone,
        "email": email,
        "status": status,
        "created_at": createdAt?.toIso8601String(),
        "detail": detail?.toJson(),
        "media": media == null ? [] : List<dynamic>.from(media!.map((x) => x)),
        "reviews": reviews == null ? [] : List<dynamic>.from(reviews!.map((x) => x.toJson())),
        "average_rating": averageRating,
        "reviews_count": reviewsCount,
    };
}

class Detail {
    String? description;
    String? features;

    Detail({
        this.description,
        this.features,
    });

    Detail copyWith({
        String? description,
        String? features,
    }) => 
        Detail(
            description: description ?? this.description,
            features: features ?? this.features,
        );

    factory Detail.fromRawJson(String str) => Detail.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory Detail.fromJson(Map<String, dynamic> json) => Detail(
        description: json["description"],
        features: json["features"],
    );

    Map<String, dynamic> toJson() => {
        "description": description,
        "features": features,
    };
}

class Review {
    int? id;
    User? user;
    String? rating;
    String? comment;
    DateTime? createdAt;

    Review({
        this.id,
        this.user,
        this.rating,
        this.comment,
        this.createdAt,
    });

    Review copyWith({
        int? id,
        User? user,
        String? rating,
        String? comment,
        DateTime? createdAt,
    }) => 
        Review(
            id: id ?? this.id,
            user: user ?? this.user,
            rating: rating ?? this.rating,
            comment: comment ?? this.comment,
            createdAt: createdAt ?? this.createdAt,
        );

    factory Review.fromRawJson(String str) => Review.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory Review.fromJson(Map<String, dynamic> json) => Review(
        id: json["id"],
        user: json["user"] == null ? null : User.fromJson(json["user"]),
        rating: json["rating"],
        comment: json["comment"],
        createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "user": user?.toJson(),
        "rating": rating,
        "comment": comment,
        "created_at": createdAt?.toIso8601String(),
    };
}

class User {
    int? id;
    String? name;
    String? avatar;

    User({
        this.id,
        this.name,
        this.avatar,
    });

    User copyWith({
        int? id,
        String? name,
        String? avatar,
    }) => 
        User(
            id: id ?? this.id,
            name: name ?? this.name,
            avatar: avatar ?? this.avatar,
        );

    factory User.fromRawJson(String str) => User.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory User.fromJson(Map<String, dynamic> json) => User(
        id: json["id"],
        name: json["name"],
        avatar: json["avatar"],
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "avatar": avatar,
    };
}
