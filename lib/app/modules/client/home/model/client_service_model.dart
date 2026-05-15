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
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(Data.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> dataMap = <String, dynamic>{};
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
    final Map<String, dynamic> data = <String, dynamic>{};
    data['page'] = page;
    data['limit'] = limit;
    data['total'] = total;
    data['pages'] = pages;
    data['sortBy'] = sortBy;
    data['sortOrder'] = sortOrder;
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
  num? experience;
  num? rating;
  num? totalReviews;
  bool? isAvailable;
  String? verification;
  num? earnings;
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
        ? json['specialization'].cast<String>()
        : [];
    workingDays = json['workingDays'] != null
        ? json['workingDays'].cast<String>()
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
      services = <Services>[];
      json['services'].forEach((v) {
        services!.add(Services.fromJson(v));
      });
    }
    if (json['media'] != null) {
      media = <Media>[];
      json['media'].forEach((v) {
        media!.add(Media.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> dataMap = <String, dynamic>{};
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
  num get totalPrice {
    if (services == null || services!.isEmpty) return 0;
    return services!.fold(0.0, (sum, service) => sum + (service.price ?? 0));
  }
}

class User {
  String? id;
  String? name;
  String? profileImage;
  String? gender;
  Location? location;

  User({this.id, this.name, this.profileImage, this.gender, this.location});

  User.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    profileImage = json['profileImage'];
    gender = json['gender'];
    location = json['location'] != null ? Location.fromJson(json['location']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['name'] = name;
    data['profileImage'] = profileImage;
    data['gender'] = gender;
    if (location != null) {
      data['location'] = location!.toJson();
    }
    return data;
  }
}

class Location {
  double? latitude;
  double? longitude;
  String? address;
  String? city;
  String? state;
  String? country;

  Location({
    this.latitude,
    this.longitude,
    this.address,
    this.city,
    this.state,
    this.country,
  });

  Location.fromJson(Map<String, dynamic> json) {
    latitude = json['latitude']?.toDouble();
    longitude = json['longitude']?.toDouble();
    address = json['address'];
    city = json['city'];
    state = json['state'];
    country = json['country'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['latitude'] = latitude;
    data['longitude'] = longitude;
    data['address'] = address;
    data['city'] = city;
    data['state'] = state;
    data['country'] = country;
    return data;
  }
}

class Services {
  String? id;
  String? professionalId;
  String? title;
  String? description;
  String? category;
  num? durationInMinutes;
  List<String>? serviceLocations;
  num? price;
  String? currency;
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
    this.currency,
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
        ? json['service_locations'].cast<String>()
        : [];
    price = json['price'];
    currency = json['currency'];
    isActive = json['isActive'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['professionalId'] = professionalId;
    data['title'] = title;
    data['description'] = description;
    data['category'] = category;
    data['durationInMinutes'] = durationInMinutes;
    data['service_locations'] = serviceLocations;
    data['price'] = price;
    data['currency'] = currency;
    data['isActive'] = isActive;
    data['createdAt'] = createdAt;
    data['updatedAt'] = updatedAt;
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
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['mediaUrl'] = mediaUrl;
    data['uploadedAt'] = uploadedAt;
    data['profileId'] = profileId;
    return data;
  }
}
