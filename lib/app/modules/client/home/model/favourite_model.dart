class FavouriteModel {
  bool? success;
  String? message;
  Meta? meta;
  List<Data>? data;

  FavouriteModel({this.success, this.message, this.meta, this.data});

  FavouriteModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    message = json['message'];
    meta = json['meta'] != null ? Meta.fromJson(json['meta']) : null;

    if (json['data'] != null) {
      data = List<Data>.from(json['data'].map((x) => Data.fromJson(x)));
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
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

  Meta({this.page, this.limit, this.total, this.pages});

  Meta.fromJson(Map<String, dynamic> json) {
    page = json['page'];
    limit = json['limit'];
    total = json['total'];
    pages = json['pages'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['page'] = page;
    data['limit'] = limit;
    data['total'] = total;
    data['pages'] = pages;
    return data;
  }
}

class Data {
  String? id;
  String? userId;
  List<String>? specialization;
  List<String>? workingDays;
  String? startTime;
  String? endTime;
  String? bio;
  int? experience;
  int? rating;
  int? totalReviews;
  bool? isAvailable;
  String? verification;
  int? earnings;
  String? createdAt;
  String? updatedAt;
  User? user;
  List<Services>? services;
  List<Media>? media;

  Data({
    this.id,
    this.userId,
    this.specialization,
    this.workingDays,
    this.startTime,
    this.endTime,
    this.bio,
    this.experience,
    this.rating,
    this.totalReviews,
    this.isAvailable,
    this.verification,
    this.earnings,
    this.createdAt,
    this.updatedAt,
    this.user,
    this.services,
    this.media,
  });

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    userId = json['userId'];

    specialization = json['specialization'] != null
        ? List<String>.from(json['specialization'])
        : [];

    workingDays = json['workingDays'] != null
        ? List<String>.from(json['workingDays'])
        : [];

    startTime = json['startTime'];
    endTime = json['endTime'];
    bio = json['bio'];
    experience = json['experience'];
    rating = json['rating'];
    totalReviews = json['totalReviews'];
    isAvailable = json['isAvailable'];
    verification = json['verification'];
    earnings = json['earnings'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];

    user = json['user'] != null ? User.fromJson(json['user']) : null;

    if (json['services'] != null) {
      services =
          List<Services>.from(json['services'].map((x) => Services.fromJson(x)));
    }

    if (json['media'] != null) {
      media = List<Media>.from(json['media'].map((x) => Media.fromJson(x)));
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};

    data['id'] = id;
    data['userId'] = userId;
    data['specialization'] = specialization;
    data['workingDays'] = workingDays;
    data['startTime'] = startTime;
    data['endTime'] = endTime;
    data['bio'] = bio;
    data['experience'] = experience;
    data['rating'] = rating;
    data['totalReviews'] = totalReviews;
    data['isAvailable'] = isAvailable;
    data['verification'] = verification;
    data['earnings'] = earnings;
    data['createdAt'] = createdAt;
    data['updatedAt'] = updatedAt;

    if (user != null) {
      data['user'] = user!.toJson();
    }

    if (services != null) {
      data['services'] = services!.map((v) => v.toJson()).toList();
    }

    if (media != null) {
      data['media'] = media!.map((v) => v.toJson()).toList();
    }

    return data;
  }
}

class User {
  String? id;
  String? name;
  String? profileImage;

  User({this.id, this.name, this.profileImage});

  User.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    profileImage = json['profileImage'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['id'] = id;
    data['name'] = name;
    data['profileImage'] = profileImage;
    return data;
  }
}

class Services {
  String? id;
  String? professionalId;
  String? title;
  String? description;
  String? category;
  int? durationInMinutes;
  List<String>? serviceLocations;
  int? price;
  bool? isActive;
  String? createdAt;
  String? updatedAt;

  Services({
    this.id,
    this.professionalId,
    this.title,
    this.description,
    this.category,
    this.durationInMinutes,
    this.serviceLocations,
    this.price,
    this.isActive,
    this.createdAt,
    this.updatedAt,
  });

  Services.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    professionalId = json['professionalId'];
    title = json['title'];
    description = json['description'];
    category = json['category'];
    durationInMinutes = json['durationInMinutes'];

    serviceLocations = json['service_locations'] != null
        ? List<String>.from(json['service_locations'])
        : [];

    price = json['price'];
    isActive = json['isActive'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};

    data['id'] = id;
    data['professionalId'] = professionalId;
    data['title'] = title;
    data['description'] = description;
    data['category'] = category;
    data['durationInMinutes'] = durationInMinutes;
    data['service_locations'] = serviceLocations;
    data['price'] = price;
    data['isActive'] = isActive;
    data['createdAt'] = createdAt;
    data['updatedAt'] = updatedAt;

    return data;
  }
}

class Media {
  String? id;
  String? mediaUrl;
  String? uploadedAt;
  String? profileId;

  Media({this.id, this.mediaUrl, this.uploadedAt, this.profileId});

  Media.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    mediaUrl = json['mediaUrl'];
    uploadedAt = json['uploadedAt'];
    profileId = json['profileId'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};

    data['id'] = id;
    data['mediaUrl'] = mediaUrl;
    data['uploadedAt'] = uploadedAt;
    data['profileId'] = profileId;

    return data;
  }
}