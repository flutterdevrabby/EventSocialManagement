import 'dart:convert';

class UpcommingEventResponseModel {
    bool? success;
    String? message;
    Data? data;
    int? code;

    UpcommingEventResponseModel({
        this.success,
        this.message,
        this.data,
        this.code,
    });

    UpcommingEventResponseModel copyWith({
        bool? success,
        String? message,
        Data? data,
        int? code,
    }) => 
        UpcommingEventResponseModel(
            success: success ?? this.success,
            message: message ?? this.message,
            data: data ?? this.data,
            code: code ?? this.code,
        );

    factory UpcommingEventResponseModel.fromRawJson(String str) => UpcommingEventResponseModel.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory UpcommingEventResponseModel.fromJson(Map<String, dynamic> json) => UpcommingEventResponseModel(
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
    List<Event>? events;
    Pagination? pagination;

    Data({
        this.events,
        this.pagination,
    });

    Data copyWith({
        List<Event>? events,
        Pagination? pagination,
    }) => 
        Data(
            events: events ?? this.events,
            pagination: pagination ?? this.pagination,
        );

    factory Data.fromRawJson(String str) => Data.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory Data.fromJson(Map<String, dynamic> json) => Data(
        events: json["events"] == null ? [] : List<Event>.from(json["events"]!.map((x) => Event.fromJson(x))),
        pagination: json["pagination"] == null ? null : Pagination.fromJson(json["pagination"]),
    );

    Map<String, dynamic> toJson() => {
        "events": events == null ? [] : List<dynamic>.from(events!.map((x) => x.toJson())),
        "pagination": pagination?.toJson(),
    };
}

class Event {
    int? id;
    String? title;
    String? description;
    DateTime? startDate;
    String? startTime;
    DateTime? endDate;
    String? endTime;
    String? timeZone;
    bool? allDayEvent;
    dynamic bannerUrl;
    List<String>? tags;
    String? status;
    DateTime? createdAt;
    int? likeCount;
    List<User>? likes;
    int? commentCount;
    List<Comment>? comments;
    int? shareCount;
    Venue? venue;
    User? user;
    Ticket? ticket;

    Event({
        this.id,
        this.title,
        this.description,
        this.startDate,
        this.startTime,
        this.endDate,
        this.endTime,
        this.timeZone,
        this.allDayEvent,
        this.bannerUrl,
        this.tags,
        this.status,
        this.createdAt,
        this.likeCount,
        this.likes,
        this.commentCount,
        this.comments,
        this.shareCount,
        this.venue,
        this.user,
        this.ticket,
    });

    Event copyWith({
        int? id,
        String? title,
        String? description,
        DateTime? startDate,
        String? startTime,
        DateTime? endDate,
        String? endTime,
        String? timeZone,
        bool? allDayEvent,
        dynamic bannerUrl,
        List<String>? tags,
        String? status,
        DateTime? createdAt,
        int? likeCount,
        List<User>? likes,
        int? commentCount,
        List<Comment>? comments,
        int? shareCount,
        Venue? venue,
        User? user,
        Ticket? ticket,
    }) => 
        Event(
            id: id ?? this.id,
            title: title ?? this.title,
            description: description ?? this.description,
            startDate: startDate ?? this.startDate,
            startTime: startTime ?? this.startTime,
            endDate: endDate ?? this.endDate,
            endTime: endTime ?? this.endTime,
            timeZone: timeZone ?? this.timeZone,
            allDayEvent: allDayEvent ?? this.allDayEvent,
            bannerUrl: bannerUrl ?? this.bannerUrl,
            tags: tags ?? this.tags,
            status: status ?? this.status,
            createdAt: createdAt ?? this.createdAt,
            likeCount: likeCount ?? this.likeCount,
            likes: likes ?? this.likes,
            commentCount: commentCount ?? this.commentCount,
            comments: comments ?? this.comments,
            shareCount: shareCount ?? this.shareCount,
            venue: venue ?? this.venue,
            user: user ?? this.user,
            ticket: ticket ?? this.ticket,
        );

    factory Event.fromRawJson(String str) => Event.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory Event.fromJson(Map<String, dynamic> json) => Event(
        id: json["id"],
        title: json["title"],
        description: json["description"],
        startDate: json["start_date"] == null ? null : DateTime.parse(json["start_date"]),
        startTime: json["start_time"],
        endDate: json["end_date"] == null ? null : DateTime.parse(json["end_date"]),
        endTime: json["end_time"],
        timeZone: json["time_zone"],
        allDayEvent: json["all_day_event"],
        bannerUrl: json["banner_url"],
        tags: json["tags"] == null ? [] : List<String>.from(json["tags"]!.map((x) => x)),
        status: json["status"],
        createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
        likeCount: json["like_count"],
        likes: json["likes"] == null ? [] : List<User>.from(json["likes"]!.map((x) => User.fromJson(x))),
        commentCount: json["comment_count"],
        comments: json["comments"] == null ? [] : List<Comment>.from(json["comments"]!.map((x) => Comment.fromJson(x))),
        shareCount: json["share_count"],
        venue: json["venue"] == null ? null : Venue.fromJson(json["venue"]),
        user: json["user"] == null ? null : User.fromJson(json["user"]),
        ticket: json["ticket"] == null ? null : Ticket.fromJson(json["ticket"]),
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "title": title,
        "description": description,
        "start_date": "${startDate!.year.toString().padLeft(4, '0')}-${startDate!.month.toString().padLeft(2, '0')}-${startDate!.day.toString().padLeft(2, '0')}",
        "start_time": startTime,
        "end_date": "${endDate!.year.toString().padLeft(4, '0')}-${endDate!.month.toString().padLeft(2, '0')}-${endDate!.day.toString().padLeft(2, '0')}",
        "end_time": endTime,
        "time_zone": timeZone,
        "all_day_event": allDayEvent,
        "banner_url": bannerUrl,
        "tags": tags == null ? [] : List<dynamic>.from(tags!.map((x) => x)),
        "status": status,
        "created_at": createdAt?.toIso8601String(),
        "like_count": likeCount,
        "likes": likes == null ? [] : List<dynamic>.from(likes!.map((x) => x.toJson())),
        "comment_count": commentCount,
        "comments": comments == null ? [] : List<dynamic>.from(comments!.map((x) => x.toJson())),
        "share_count": shareCount,
        "venue": venue?.toJson(),
        "user": user?.toJson(),
        "ticket": ticket?.toJson(),
    };
}

class Comment {
    int? id;
    User? user;
    String? comment;
    dynamic parentId;
    DateTime? createdAt;

    Comment({
        this.id,
        this.user,
        this.comment,
        this.parentId,
        this.createdAt,
    });

    Comment copyWith({
        int? id,
        User? user,
        String? comment,
        dynamic parentId,
        DateTime? createdAt,
    }) => 
        Comment(
            id: id ?? this.id,
            user: user ?? this.user,
            comment: comment ?? this.comment,
            parentId: parentId ?? this.parentId,
            createdAt: createdAt ?? this.createdAt,
        );

    factory Comment.fromRawJson(String str) => Comment.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory Comment.fromJson(Map<String, dynamic> json) => Comment(
        id: json["id"],
        user: json["user"] == null ? null : User.fromJson(json["user"]),
        comment: json["comment"],
        parentId: json["parent_id"],
        createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "user": user?.toJson(),
        "comment": comment,
        "parent_id": parentId,
        "created_at": createdAt?.toIso8601String(),
    };
}

class User {
    int? id;
    String? name;
    dynamic avatar;
    String? email;

    User({
        this.id,
        this.name,
        this.avatar,
        this.email,
    });

    User copyWith({
        int? id,
        String? name,
        dynamic avatar,
        String? email,
    }) => 
        User(
            id: id ?? this.id,
            name: name ?? this.name,
            avatar: avatar ?? this.avatar,
            email: email ?? this.email,
        );

    factory User.fromRawJson(String str) => User.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory User.fromJson(Map<String, dynamic> json) => User(
        id: json["id"],
        name: json["name"],
        avatar: json["avatar"],
        email: json["email"],
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "avatar": avatar,
        "email": email,
    };
}

class Ticket {
    int? id;
    String? name;
    DateTime? startDate;
    String? startTime;
    DateTime? endDate;
    String? endTime;
    String? price;
    String? capacityType;
    int? sharedCapacity;
    dynamic independentCapacity;
    String? externalTicketUrl;
    String? sku;
    String? attendeeCollection;

    Ticket({
        this.id,
        this.name,
        this.startDate,
        this.startTime,
        this.endDate,
        this.endTime,
        this.price,
        this.capacityType,
        this.sharedCapacity,
        this.independentCapacity,
        this.externalTicketUrl,
        this.sku,
        this.attendeeCollection,
    });

    Ticket copyWith({
        int? id,
        String? name,
        DateTime? startDate,
        String? startTime,
        DateTime? endDate,
        String? endTime,
        String? price,
        String? capacityType,
        int? sharedCapacity,
        dynamic independentCapacity,
        String? externalTicketUrl,
        String? sku,
        String? attendeeCollection,
    }) => 
        Ticket(
            id: id ?? this.id,
            name: name ?? this.name,
            startDate: startDate ?? this.startDate,
            startTime: startTime ?? this.startTime,
            endDate: endDate ?? this.endDate,
            endTime: endTime ?? this.endTime,
            price: price ?? this.price,
            capacityType: capacityType ?? this.capacityType,
            sharedCapacity: sharedCapacity ?? this.sharedCapacity,
            independentCapacity: independentCapacity ?? this.independentCapacity,
            externalTicketUrl: externalTicketUrl ?? this.externalTicketUrl,
            sku: sku ?? this.sku,
            attendeeCollection: attendeeCollection ?? this.attendeeCollection,
        );

    factory Ticket.fromRawJson(String str) => Ticket.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory Ticket.fromJson(Map<String, dynamic> json) => Ticket(
        id: json["id"],
        name: json["name"],
        startDate: json["start_date"] == null ? null : DateTime.parse(json["start_date"]),
        startTime: json["start_time"],
        endDate: json["end_date"] == null ? null : DateTime.parse(json["end_date"]),
        endTime: json["end_time"],
        price: json["price"],
        capacityType: json["capacity_type"],
        sharedCapacity: json["shared_capacity"],
        independentCapacity: json["independent_capacity"],
        externalTicketUrl: json["external_ticket_url"],
        sku: json["sku"],
        attendeeCollection: json["attendee_collection"],
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "start_date": "${startDate!.year.toString().padLeft(4, '0')}-${startDate!.month.toString().padLeft(2, '0')}-${startDate!.day.toString().padLeft(2, '0')}",
        "start_time": startTime,
        "end_date": "${endDate!.year.toString().padLeft(4, '0')}-${endDate!.month.toString().padLeft(2, '0')}-${endDate!.day.toString().padLeft(2, '0')}",
        "end_time": endTime,
        "price": price,
        "capacity_type": capacityType,
        "shared_capacity": sharedCapacity,
        "independent_capacity": independentCapacity,
        "external_ticket_url": externalTicketUrl,
        "sku": sku,
        "attendee_collection": attendeeCollection,
    };
}

class Venue {
    dynamic venueId;
    dynamic venueName;
    dynamic location;
    dynamic email;
    dynamic phone;

    Venue({
        this.venueId,
        this.venueName,
        this.location,
        this.email,
        this.phone,
    });

    Venue copyWith({
        dynamic venueId,
        dynamic venueName,
        dynamic location,
        dynamic email,
        dynamic phone,
    }) => 
        Venue(
            venueId: venueId ?? this.venueId,
            venueName: venueName ?? this.venueName,
            location: location ?? this.location,
            email: email ?? this.email,
            phone: phone ?? this.phone,
        );

    factory Venue.fromRawJson(String str) => Venue.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory Venue.fromJson(Map<String, dynamic> json) => Venue(
        venueId: json["venue_id"],
        venueName: json["venue_name"],
        location: json["location"],
        email: json["email"],
        phone: json["phone"],
    );

    Map<String, dynamic> toJson() => {
        "venue_id": venueId,
        "venue_name": venueName,
        "location": location,
        "email": email,
        "phone": phone,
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
