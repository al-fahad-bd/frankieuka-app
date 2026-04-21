class ReviewModel {
  bool? success;
  String? message;
  Meta? meta;
  List<Data>? data;

  ReviewModel({this.success, this.message, this.meta, this.data});

  ReviewModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    message = json['message'];
    meta = json['meta'] != null ? new Meta.fromJson(json['meta']) : null;
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(new Data.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['success'] = this.success;
    data['message'] = this.message;
    if (this.meta != null) {
      data['meta'] = this.meta!.toJson();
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
        ? new Distribution.fromJson(json['distribution'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['page'] = this.page;
    data['limit'] = this.limit;
    data['total'] = this.total;
    data['pages'] = this.pages;
    data['averageRating'] = this.averageRating;
    if (this.distribution != null) {
      data['distribution'] = this.distribution!.toJson();
    }
    return data;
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
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['1'] = this.i1;
    data['2'] = this.i2;
    data['3'] = this.i3;
    data['4'] = this.i4;
    data['5'] = this.i5;
    return data;
  }
}

class Data {
  String? id;
  Null bookingId;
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
        ? new Reviewer.fromJson(json['reviewer'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['bookingId'] = this.bookingId;
    data['reviewerId'] = this.reviewerId;
    data['professionalId'] = this.professionalId;
    data['rating'] = this.rating;
    data['comment'] = this.comment;
    data['createdAt'] = this.createdAt;
    data['professionalProfileId'] = this.professionalProfileId;
    if (this.reviewer != null) {
      data['reviewer'] = this.reviewer!.toJson();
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
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    data['profileImage'] = this.profileImage;
    return data;
  }
}
