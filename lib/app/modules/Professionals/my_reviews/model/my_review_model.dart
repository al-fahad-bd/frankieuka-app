class MyReviewModel {
  bool? success;
  String? message;
  Meta? meta;
  List<Data>? data;

  MyReviewModel({this.success, this.message, this.meta, this.data});

  MyReviewModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    message = json['message'];
    meta = json['meta'] != null ? Meta.fromJson(json['meta']) : null;

    if (json['data'] != null) {
      data = List<Data>.from(json['data'].map((x) => Data.fromJson(x)));
    }
  }

  Map<String, dynamic> toJson() {
    return {
      'success': success,
      'message': message,
      'meta': meta?.toJson(),
      'data': data?.map((x) => x.toJson()).toList(),
    };
  }
}

class Meta {
  int? page;
  int? limit;
  int? total;
  int? pages;
  int? averageRating;
  Distribution? distribution;

  Meta({
    this.page,
    this.limit,
    this.total,
    this.pages,
    this.averageRating,
    this.distribution,
  });

  Meta.fromJson(Map<String, dynamic> json) {
    page = json['page'];
    limit = json['limit'];
    total = json['total'];
    pages = json['pages'];
    averageRating = json['averageRating'];
    distribution = json['distribution'] != null
        ? Distribution.fromJson(json['distribution'])
        : null;
  }

  Map<String, dynamic> toJson() {
    return {
      'page': page,
      'limit': limit,
      'total': total,
      'pages': pages,
      'averageRating': averageRating,
      'distribution': distribution?.toJson(),
    };
  }
}

class Distribution {
  int? i1;
  int? i2;
  int? i3;
  int? i4;
  int? i5;

  Distribution({this.i1, this.i2, this.i3, this.i4, this.i5});

  Distribution.fromJson(Map<String, dynamic> json) {
    i1 = json['1'];
    i2 = json['2'];
    i3 = json['3'];
    i4 = json['4'];
    i5 = json['5'];
  }

  Map<String, dynamic> toJson() {
    return {'1': i1, '2': i2, '3': i3, '4': i4, '5': i5};
  }
}

class Data {
  String? id;
  dynamic bookingId; // ✅ FIXED
  String? reviewerId;
  String? professionalId;
  int? rating;
  String? comment;
  String? createdAt;
  String? professionalProfileId;
  Reviewer? reviewer;

  Data({
    this.id,
    this.bookingId,
    this.reviewerId,
    this.professionalId,
    this.rating,
    this.comment,
    this.createdAt,
    this.professionalProfileId,
    this.reviewer,
  });

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    bookingId = json['bookingId'];
    reviewerId = json['reviewerId'];
    professionalId = json['professionalId'];
    rating = json['rating'];
    comment = json['comment'];
    createdAt = json['createdAt'];
    professionalProfileId = json['professionalProfileId'];
    reviewer = json['reviewer'] != null
        ? Reviewer.fromJson(json['reviewer'])
        : null;
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'bookingId': bookingId,
      'reviewerId': reviewerId,
      'professionalId': professionalId,
      'rating': rating,
      'comment': comment,
      'createdAt': createdAt,
      'professionalProfileId': professionalProfileId,
      'reviewer': reviewer?.toJson(),
    };
  }
}

class Reviewer {
  String? id;
  String? name;
  String? profileImage;

  Reviewer({this.id, this.name, this.profileImage});

  Reviewer.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    profileImage = json['profileImage'];
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'name': name, 'profileImage': profileImage};
  }
}
