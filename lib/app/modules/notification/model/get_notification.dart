class GetNotification {
  bool? success;
  String? message;
  Meta? meta;
  NotificationData? data;

  GetNotification({this.success, this.message, this.meta, this.data});

  GetNotification.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    message = json['message'];
    meta = json['meta'] != null ? Meta.fromJson(json['meta']) : null;
    data = json['data'] != null
        ? NotificationData.fromJson(json['data'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['success'] = success;
    data['message'] = message;
    if (meta != null) {
      data['meta'] = meta!.toJson();
    }
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class Meta {
  int? page;
  int? limit;
  int? total;
  int? pages;

  Meta({this.page, this.limit, this.total, this.pages});

  Meta.fromJson(Map<String, dynamic> json) {
    page = json['page'];
    limit = json['limit'];
    total = json['total'];
    pages = json['pages'];
  }

  Map<String, dynamic> toJson() {
    return {'page': page, 'limit': limit, 'total': total, 'pages': pages};
  }
}

class NotificationData {
  List<NotificationItem>? list;
  String? illustrationImage;

  NotificationData({this.list, this.illustrationImage});

  NotificationData.fromJson(Map<String, dynamic> json) {
    if (json['list'] != null) {
      list = (json['list'] as List)
          .map((e) => NotificationItem.fromJson(e))
          .toList();
    }
    illustrationImage = json['illustrationImage'];
  }

  Map<String, dynamic> toJson() {
    return {
      'list': list?.map((e) => e.toJson()).toList(),
      'illustrationImage': illustrationImage,
    };
  }
}

class NotificationItem {
  String? id;
  Sender? sender;
  String? title;
  String? body;
  bool? isRead;
  String? createdAt;

  NotificationItem({
    this.id,
    this.sender,
    this.title,
    this.body,
    this.isRead,
    this.createdAt,
  });

  NotificationItem.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    sender = json['sender'] != null ? Sender.fromJson(json['sender']) : null;
    title = json['title'];
    body = json['body'];
    isRead = json['isRead'];
    createdAt = json['createdAt'];
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'sender': sender?.toJson(),
      'title': title,
      'body': body,
      'isRead': isRead,
      'createdAt': createdAt,
    };
  }
}

class Sender {
  String? id;
  String? name;
  String? profileImage;

  Sender({this.id, this.name, this.profileImage});

  Sender.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    profileImage = json['profileImage'];
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'name': name, 'profileImage': profileImage};
  }
}
