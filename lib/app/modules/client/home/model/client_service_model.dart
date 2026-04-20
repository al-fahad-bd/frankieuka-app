class ClientServiceModel {
  bool? success;
  String? message;
  Meta? meta;
  List<Data>? data;

  ClientServiceModel({this.success, this.message, this.meta, this.data});

  ClientServiceModel.fromJson(Map<String, dynamic> json) {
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
    final Map<String, dynamic> dataMap = new Map<String, dynamic>();
    dataMap['success'] = this.success;
    dataMap['message'] = this.message;
    if (this.meta != null) {
      dataMap['meta'] = this.meta!.toJson();
    }
    if (this.data != null) {
      dataMap['data'] = this.data!.map((v) => v.toJson()).toList();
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

  Meta(
      {this.page,
      this.limit,
      this.total,
      this.pages,
      this.sortBy,
      this.sortOrder});

  Meta.fromJson(Map<String, dynamic> json) {
    page = json['page'];
    limit = json['limit'];
    total = json['total'];
    pages = json['pages'];
    sortBy = json['sortBy'];
    sortOrder = json['sortOrder'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['page'] = this.page;
    data['limit'] = this.limit;
    data['total'] = this.total;
    data['pages'] = this.pages;
    data['sortBy'] = this.sortBy;
    data['sortOrder'] = this.sortOrder;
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

  Data(
      {this.id,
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
      this.media});

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    userId = json['userId'];
    specialization = json['specialization'] != null ? json['specialization'].cast<String>() : [];
    workingDays = json['workingDays'] != null ? json['workingDays'].cast<String>() : [];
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
    user = json['user'] != null ? new User.fromJson(json['user']) : null;
    if (json['services'] != null) {
      services = <Services>[];
      json['services'].forEach((v) {
        services!.add(new Services.fromJson(v));
      });
    }
    if (json['media'] != null) {
      media = <Media>[];
      json['media'].forEach((v) {
        media!.add(new Media.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> dataMap = new Map<String, dynamic>();
    dataMap['id'] = this.id;
    dataMap['userId'] = this.userId;
    dataMap['specialization'] = this.specialization;
    dataMap['workingDays'] = this.workingDays;
    dataMap['startTime'] = this.startTime;
    dataMap['endTime'] = this.endTime;
    dataMap['bio'] = this.bio;
    dataMap['experience'] = this.experience;
    dataMap['rating'] = this.rating;
    dataMap['totalReviews'] = this.totalReviews;
    dataMap['isAvailable'] = this.isAvailable;
    dataMap['verification'] = this.verification;
    dataMap['earnings'] = this.earnings;
    dataMap['createdAt'] = this.createdAt;
    dataMap['updatedAt'] = this.updatedAt;
    if (this.user != null) {
      dataMap['user'] = this.user!.toJson();
    }
    if (this.services != null) {
      dataMap['services'] = this.services!.map((v) => v.toJson()).toList();
    }
    if (this.media != null) {
      dataMap['media'] = this.media!.map((v) => v.toJson()).toList();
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
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    data['profileImage'] = this.profileImage;
    data['gender'] = this.gender;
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
  String? currency;
  bool? isActive;
  String? createdAt;
  String? updatedAt;

  Services(
      {this.id,
      this.professionalId,
      this.title,
      this.description,
      this.category,
      this.durationInMinutes,
      this.serviceLocations,
      this.price,
      this.currency,
      this.isActive,
      this.createdAt,
      this.updatedAt});

  Services.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    professionalId = json['professionalId'];
    title = json['title'];
    description = json['description'];
    category = json['category'];
    durationInMinutes = json['durationInMinutes'];
    serviceLocations = json['service_locations'] != null ? json['service_locations'].cast<String>() : [];
    price = json['price'];
    currency = json['currency'];
    isActive = json['isActive'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['professionalId'] = this.professionalId;
    data['title'] = this.title;
    data['description'] = this.description;
    data['category'] = this.category;
    data['durationInMinutes'] = this.durationInMinutes;
    data['service_locations'] = this.serviceLocations;
    data['price'] = this.price;
    data['currency'] = this.currency;
    data['isActive'] = this.isActive;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    return data;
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
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['mediaUrl'] = this.mediaUrl;
    data['uploadedAt'] = this.uploadedAt;
    data['profileId'] = this.profileId;
    return data;
  }
}
