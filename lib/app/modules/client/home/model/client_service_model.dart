class ClientServiceModel {
  bool? success;
  String? message;
  Meta? meta;
  List<Data>? data;

  ClientServiceModel({this.success, this.message, this.meta, this.data});

  ClientServiceModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    message = json['message'];
    meta = json['meta'] != null ? Meta.fromJson(json['meta']) : null;

    if (json['data'] != null) {
      data = List<Data>.from(json['data'].map((x) => Data.fromJson(x)));
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> dataMap = {};

    dataMap['success'] = success;
    dataMap['message'] = message;

    if (meta != null) {
      dataMap['meta'] = meta!.toJson();
    }

    if (data != null) {
      dataMap['data'] = data!.map((v) => v.toJson()).toList();
    }

    return dataMap;
  }
}

class Meta {
  int? page;
  int? limit;
  int? total;
  int? pages;
  String? sortBy;
  String? sortOrder;

  Meta({
    this.page,
    this.limit,
    this.total,
    this.pages,
    this.sortBy,
    this.sortOrder,
  });

  Meta.fromJson(Map<String, dynamic> json) {
    page = json['page'];
    limit = json['limit'];
    total = json['total'];
    pages = json['pages'];
    sortBy = json['sortBy'];
    sortOrder = json['sortOrder'];
  }

  Map<String, dynamic> toJson() {
    return {
      "page": page,
      "limit": limit,
      "total": total,
      "pages": pages,
      "sortBy": sortBy,
      "sortOrder": sortOrder,
    };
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
      services = List<Services>.from(
        json['services'].map((x) => Services.fromJson(x)),
      );
    }

    if (json['media'] != null) {
      media = List<Media>.from(json['media'].map((x) => Media.fromJson(x)));
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> dataMap = {};

    dataMap['id'] = id;
    dataMap['userId'] = userId;
    dataMap['specialization'] = specialization;
    dataMap['workingDays'] = workingDays;
    dataMap['startTime'] = startTime;
    dataMap['endTime'] = endTime;
    dataMap['bio'] = bio;
    dataMap['experience'] = experience;
    dataMap['rating'] = rating;
    dataMap['totalReviews'] = totalReviews;
    dataMap['isAvailable'] = isAvailable;
    dataMap['verification'] = verification;
    dataMap['earnings'] = earnings;
    dataMap['createdAt'] = createdAt;
    dataMap['updatedAt'] = updatedAt;

    if (user != null) {
      dataMap['user'] = user!.toJson();
    }

    if (services != null) {
      dataMap['services'] = services!.map((v) => v.toJson()).toList();
    }

    if (media != null) {
      dataMap['media'] = media!.map((v) => v.toJson()).toList();
    }

    return dataMap;
  }

  /// Sum of prices from all services
  int get totalPrice {
    if (services == null || services!.isEmpty) return 0;
    return services!.fold(0, (sum, service) => sum + (service.price ?? 0));
  }
}

class User {
  String? id;
  String? name;
  String? profileImage;
  String? gender;

  User({this.id, this.name, this.profileImage, this.gender});

  User.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    profileImage = json['profileImage'];
    gender = json['gender'];
  }

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "name": name,
      "profileImage": profileImage,
      "gender": gender,
    };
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
    return {
      "id": id,
      "professionalId": professionalId,
      "title": title,
      "description": description,
      "category": category,
      "durationInMinutes": durationInMinutes,
      "service_locations": serviceLocations,
      "price": price,
      "isActive": isActive,
      "createdAt": createdAt,
      "updatedAt": updatedAt,
    };
  }

  /// Map API category to display title
  String get displayCategory {
    switch (category?.toUpperCase()) {
      case 'HAIRCUT':
      case 'HAIRTRANSPLANT':
        return 'Haircut';
      case 'EYELASH':
        return 'Makeup';
      case 'NAILS':
      case 'MASSAGE':
        return 'Nails';
      case 'SKINCARE':
        return 'Skin';
      case 'TATTOO':
        return 'Tattoo';
      default:
        return category ?? 'Other';
    }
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
    return {
      "id": id,
      "mediaUrl": mediaUrl,
      "uploadedAt": uploadedAt,
      "profileId": profileId,
    };
  }
}
