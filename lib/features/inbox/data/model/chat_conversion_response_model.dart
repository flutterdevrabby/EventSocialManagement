import 'dart:convert';

class ChatConversionResponseModel {
  bool? success;
  String? message;
  Data? data;
  int? code;

  ChatConversionResponseModel({
    this.success,
    this.message,
    this.data,
    this.code,
  });

  ChatConversionResponseModel copyWith({
    bool? success,
    String? message,
    Data? data,
    int? code,
  }) => ChatConversionResponseModel(
    success: success ?? this.success,
    message: message ?? this.message,
    data: data ?? this.data,
    code: code ?? this.code,
  );

  factory ChatConversionResponseModel.fromRawJson(String str) =>
      ChatConversionResponseModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ChatConversionResponseModel.fromJson(Map<String, dynamic> json) =>
      ChatConversionResponseModel(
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
  Receiver? receiver;
  Receiver? sender;
  DataRoom? room;
  List<Chat>? chat;
  Pagination? pagination;

  Data({this.receiver, this.sender, this.room, this.chat, this.pagination});

  Data copyWith({
    Receiver? receiver,
    Receiver? sender,
    DataRoom? room,
    List<Chat>? chat,
    Pagination? pagination,
  }) => Data(
    receiver: receiver ?? this.receiver,
    sender: sender ?? this.sender,
    room: room ?? this.room,
    chat: chat ?? this.chat,
    pagination: pagination ?? this.pagination,
  );

  factory Data.fromRawJson(String str) => Data.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    receiver:
        json["receiver"] == null ? null : Receiver.fromJson(json["receiver"]),
    sender: json["sender"] == null ? null : Receiver.fromJson(json["sender"]),
    room: json["room"] == null ? null : DataRoom.fromJson(json["room"]),
    chat:
        json["chat"] == null
            ? []
            : List<Chat>.from(json["chat"]!.map((x) => Chat.fromJson(x))),
    pagination:
        json["pagination"] == null
            ? null
            : Pagination.fromJson(json["pagination"]),
  );

  Map<String, dynamic> toJson() => {
    "receiver": receiver?.toJson(),
    "sender": sender?.toJson(),
    "room": room?.toJson(),
    "chat":
        chat == null ? [] : List<dynamic>.from(chat!.map((x) => x.toJson())),
    "pagination": pagination?.toJson(),
  };
}

class Chat {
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
  Receiver? sender;
  Receiver? receiver;
  ChatRoom? room;

  Chat({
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
    this.sender,
    this.receiver,
    this.room,
  });

  Chat copyWith({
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
    Receiver? sender,
    Receiver? receiver,
    ChatRoom? room,
  }) => Chat(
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
    sender: sender ?? this.sender,
    receiver: receiver ?? this.receiver,
    room: room ?? this.room,
  );

  factory Chat.fromRawJson(String str) => Chat.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Chat.fromJson(Map<String, dynamic> json) => Chat(
    id: json["id"],
    senderId: json["sender_id"],
    receiverId: json["receiver_id"],
    roomId: json["room_id"],
    text: json["text"],
    file: json["file"],
    status: json["status"],
    createdAt:
        json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
    humanizeDate: json["humanize_date"],
    shortText: json["short_text"],
    type: json["type"],
    sender: json["sender"] == null ? null : Receiver.fromJson(json["sender"]),
    receiver:
        json["receiver"] == null ? null : Receiver.fromJson(json["receiver"]),
    room: json["room"] == null ? null : ChatRoom.fromJson(json["room"]),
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
    "sender": sender?.toJson(),
    "receiver": receiver?.toJson(),
    "room": room?.toJson(),
  };
}

class Receiver {
  int? id;
  String? fName;
  String? lName;
  String? avatar;
  DateTime? lastActivityAt;

  Receiver({this.id, this.fName, this.lName, this.avatar, this.lastActivityAt});

  Receiver copyWith({
    int? id,
    String? fName,
    String? lName,
    String? avatar,
    DateTime? lastActivityAt,
  }) => Receiver(
    id: id ?? this.id,
    fName: fName ?? this.fName,
    lName: lName ?? this.lName,
    avatar: avatar ?? this.avatar,
    lastActivityAt: lastActivityAt ?? this.lastActivityAt,
  );

  factory Receiver.fromRawJson(String str) =>
      Receiver.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Receiver.fromJson(Map<String, dynamic> json) => Receiver(
    id: json["id"],
    fName: json["f_name"],
    lName: json["l_name"],
    avatar: json["avatar"],
    lastActivityAt:
        json["last_activity_at"] == null
            ? null
            : DateTime.parse(json["last_activity_at"]),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "f_name": fName,
    "l_name": lName,
    "avatar": avatar,
    "last_activity_at": lastActivityAt?.toIso8601String(),
  };
}

class ChatRoom {
  int? id;
  int? userOneId;
  int? userTwoId;

  ChatRoom({this.id, this.userOneId, this.userTwoId});

  ChatRoom copyWith({int? id, int? userOneId, int? userTwoId}) => ChatRoom(
    id: id ?? this.id,
    userOneId: userOneId ?? this.userOneId,
    userTwoId: userTwoId ?? this.userTwoId,
  );

  factory ChatRoom.fromRawJson(String str) =>
      ChatRoom.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ChatRoom.fromJson(Map<String, dynamic> json) => ChatRoom(
    id: json["id"],
    userOneId: json["user_one_id"],
    userTwoId: json["user_two_id"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "user_one_id": userOneId,
    "user_two_id": userTwoId,
  };
}

class Pagination {
  int? total;
  int? currentPage;
  int? lastPage;
  int? perPage;

  Pagination({this.total, this.currentPage, this.lastPage, this.perPage});

  Pagination copyWith({
    int? total,
    int? currentPage,
    int? lastPage,
    int? perPage,
  }) => Pagination(
    total: total ?? this.total,
    currentPage: currentPage ?? this.currentPage,
    lastPage: lastPage ?? this.lastPage,
    perPage: perPage ?? this.perPage,
  );

  factory Pagination.fromRawJson(String str) =>
      Pagination.fromJson(json.decode(str));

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

class DataRoom {
  int? id;
  int? userOneId;
  int? userTwoId;
  DateTime? createdAt;
  DateTime? updatedAt;

  DataRoom({
    this.id,
    this.userOneId,
    this.userTwoId,
    this.createdAt,
    this.updatedAt,
  });

  DataRoom copyWith({
    int? id,
    int? userOneId,
    int? userTwoId,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => DataRoom(
    id: id ?? this.id,
    userOneId: userOneId ?? this.userOneId,
    userTwoId: userTwoId ?? this.userTwoId,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );

  factory DataRoom.fromRawJson(String str) =>
      DataRoom.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory DataRoom.fromJson(Map<String, dynamic> json) => DataRoom(
    id: json["id"],
    userOneId: json["user_one_id"],
    userTwoId: json["user_two_id"],
    createdAt:
        json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
    updatedAt:
        json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "user_one_id": userOneId,
    "user_two_id": userTwoId,
    "created_at": createdAt?.toIso8601String(),
    "updated_at": updatedAt?.toIso8601String(),
  };
}

class EnumValues<T> {
  Map<String, T> map;
  late Map<T, String> reverseMap;

  EnumValues(this.map);

  Map<T, String> get reverse {
    reverseMap = map.map((k, v) => MapEntry(v, k));
    return reverseMap;
  }
}
