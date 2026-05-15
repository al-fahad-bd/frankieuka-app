class ReviewModel {
  bool? success;
  String? message;
  Meta? meta;
  List<Data>? data;

  ReviewModel({this.success, this.message, this.meta, this.data});

  ReviewModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    message = json['message'];
    meta = json['meta'] != null ? Meta.fromJson(json['meta']) : null;
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(Data.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['success'] = success;
    data['message'] = message;
    if (meta != null) {
      data['meta'] = meta!.toJson();
    }
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Meta {
  int? page;
  int? limit;
  int? total;
  int? pages;
  num? averageRating;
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
    final Map<String, dynamic> data = <String, dynamic>{};
    data['page'] = page;
    data['limit'] = limit;
    data['total'] = total;
    data['pages'] = pages;
    data['averageRating'] = averageRating;
    if (distribution != null) {
      data['distribution'] = distribution!.toJson();
    }
    return data;
  }
}

class Distribution {
  num? i1;
  num? i2;
  num? i3;
  num? i4;
  num? i5;

  Distribution({this.i1, this.i2, this.i3, this.i4, this.i5});

  Distribution.fromJson(Map<String, dynamic> json) {
    i1 = json['1'];
    i2 = json['2'];
    i3 = json['3'];
    i4 = json['4'];
    i5 = json['5'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['1'] = i1;
    data['2'] = i2;
    data['3'] = i3;
    data['4'] = i4;
    data['5'] = i5;
    return data;
  }
}

class Data {
  String? id;
  Null bookingId;
  String? reviewerId;
  String? professionalId;
  num? rating;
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
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['bookingId'] = bookingId;
    data['reviewerId'] = reviewerId;
    data['professionalId'] = professionalId;
    data['rating'] = rating;
    data['comment'] = comment;
    data['createdAt'] = createdAt;
    data['professionalProfileId'] = professionalProfileId;
    if (reviewer != null) {
      data['reviewer'] = reviewer!.toJson();
    }
    return data;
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
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['name'] = name;
    data['profileImage'] = profileImage;
    return data;
  }
}
