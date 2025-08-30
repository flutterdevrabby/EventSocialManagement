import 'dart:convert';

class ChatListResponseModel {
    bool? success;
    String? message;
    Data? data;

    ChatListResponseModel({
        this.success,
        this.message,
        this.data,
    });

    ChatListResponseModel copyWith({
        bool? success,
        String? message,
        Data? data,
    }) => 
        ChatListResponseModel(
            success: success ?? this.success,
            message: message ?? this.message,
            data: data ?? this.data,
        );

    factory ChatListResponseModel.fromRawJson(String str) => ChatListResponseModel.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory ChatListResponseModel.fromJson(Map<String, dynamic> json) => ChatListResponseModel(
        success: json["success"],
        message: json["message"],
        data: json["data"] == null ? null : Data.fromJson(json["data"]),
    );

    Map<String, dynamic> toJson() => {
        "success": success,
        "message": message,
        "data": data?.toJson(),
    };
}

class Data {
    List<User>? users;

    Data({
        this.users,
    });

    Data copyWith({
        List<User>? users,
    }) => 
        Data(
            users: users ?? this.users,
        );

    factory Data.fromRawJson(String str) => Data.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory Data.fromJson(Map<String, dynamic> json) => Data(
        users: json["users"] == null ? [] : List<User>.from(json["users"]!.map((x) => User.fromJson(x))),
    );

    Map<String, dynamic> toJson() => {
        "users": users == null ? [] : List<dynamic>.from(users!.map((x) => x.toJson())),
    };
}

class User {
    int? id;
    String? fName;
    String? lName;
    String? email;
    String? avatar;
    DateTime? lastActivityAt;
    LastChat? lastChat;
    bool? isActive;

    User({
        this.id,
        this.fName,
        this.lName,
        this.email,
        this.avatar,
        this.lastActivityAt,
        this.lastChat,
        this.isActive,
    });

    User copyWith({
        int? id,
        String? fName,
        String? lName,
        String? email,
        String? avatar,
        DateTime? lastActivityAt,
        LastChat? lastChat,
        bool? isActive,
    }) => 
        User(
            id: id ?? this.id,
            fName: fName ?? this.fName,
            lName: lName ?? this.lName,
            email: email ?? this.email,
            avatar: avatar ?? this.avatar,
            lastActivityAt: lastActivityAt ?? this.lastActivityAt,
            lastChat: lastChat ?? this.lastChat,
            isActive: isActive ?? this.isActive,
        );

    factory User.fromRawJson(String str) => User.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory User.fromJson(Map<String, dynamic> json) => User(
        id: json["id"],
        fName: json["f_name"],
        lName: json["l_name"],
        email: json["email"],
        avatar: json["avatar"],
        lastActivityAt: json["last_activity_at"] == null ? null : DateTime.parse(json["last_activity_at"]),
        lastChat: json["last_chat"] == null ? null : LastChat.fromJson(json["last_chat"]),
        isActive: json["is_active"],
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "f_name": fName,
        "l_name": lName,
        "email": email,
        "avatar": avatar,
        "last_activity_at": lastActivityAt?.toIso8601String(),
        "last_chat": lastChat?.toJson(),
        "is_active": isActive,
    };
}

class LastChat {
    int? id;
    int? senderId;
    int? receiverId;
    int? roomId;
    String? text;
    dynamic file;
    String? status;
    DateTime? createdAt;
    String? humanizeDate;
    String? shortText;
    String? type;

    LastChat({
        this.id,
        this.senderId,
        this.receiverId,
        this.roomId,
        this.text,
        this.file,
        this.status,
        this.createdAt,
        this.humanizeDate,
        this.shortText,
        this.type,
    });

    LastChat copyWith({
        int? id,
        int? senderId,
        int? receiverId,
        int? roomId,
        String? text,
        dynamic file,
        String? status,
        DateTime? createdAt,
        String? humanizeDate,
        String? shortText,
        String? type,
    }) => 
        LastChat(
            id: id ?? this.id,
            senderId: senderId ?? this.senderId,
            receiverId: receiverId ?? this.receiverId,
            roomId: roomId ?? this.roomId,
            text: text ?? this.text,
            file: file ?? this.file,
            status: status ?? this.status,
            createdAt: createdAt ?? this.createdAt,
            humanizeDate: humanizeDate ?? this.humanizeDate,
            shortText: shortText ?? this.shortText,
            type: type ?? this.type,
        );

    factory LastChat.fromRawJson(String str) => LastChat.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory LastChat.fromJson(Map<String, dynamic> json) => LastChat(
        id: json["id"],
        senderId: json["sender_id"],
        receiverId: json["receiver_id"],
        roomId: json["room_id"],
        text: json["text"],
        file: json["file"],
        status: json["status"],
        createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
        humanizeDate: json["humanize_date"],
        shortText: json["short_text"],
        type: json["type"],
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "sender_id": senderId,
        "receiver_id": receiverId,
        "room_id": roomId,
        "text": text,
        "file": file,
        "status": status,
        "created_at": createdAt?.toIso8601String(),
        "humanize_date": humanizeDate,
        "short_text": shortText,
        "type": type,
    };
}
