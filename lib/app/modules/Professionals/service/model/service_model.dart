class ServiceModel {
  bool? success;
  String? message;
  List<ServiceData>? data;

  ServiceModel({this.success, this.message, this.data});

  ServiceModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    message = json['message'];

    if (json['data'] != null) {
      data = (json['data'] as List)
          .map((v) => ServiceData.fromJson(v))
          .toList();
    }
  }

  Map<String, dynamic> toJson() => {
    'success': success,
    'message': message,
    'data': data?.map((v) => v.toJson()).toList(),
  };
}

class ServiceData {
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
  Professional? professional;

  ServiceData({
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
    this.professional,
  });

  ServiceData.fromJson(Map<String, dynamic> json) {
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
    currency = json['currency'];
    isActive = json['isActive'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];

    professional = json['professional'] != null
        ? Professional.fromJson(json['professional'])
        : null;
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'professionalId': professionalId,
    'title': title,
    'description': description,
    'category': category,
    'durationInMinutes': durationInMinutes,
    'service_locations': serviceLocations,
    'price': price,
    'currency': currency,
    'isActive': isActive,
    'createdAt': createdAt,
    'updatedAt': updatedAt,
    'professional': professional?.toJson(),
  };
}

class Professional {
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

  Professional({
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
  });

  Professional.fromJson(Map<String, dynamic> json) {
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
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'userId': userId,
    'specialization': specialization,
    'workingDays': workingDays,
    'startTime': startTime,
    'endTime': endTime,
    'bio': bio,
    'experience': experience,
    'rating': rating,
    'totalReviews': totalReviews,
    'isAvailable': isAvailable,
    'verification': verification,
    'earnings': earnings,
    'createdAt': createdAt,
    'updatedAt': updatedAt,
    'user': user?.toJson(),
  };
}

class User {
  Location? location;
  String? id;
  String? name;
  String? email;
  String? phone;
  String? stripeAccountId;
  String? stripeCustomerId;
  String? primaryCurrency;
  bool? isProfileCompleted;
  bool? isEmailVerified;
  String? password;
  String? role;
  String? status;
  String? profileImage;
  String? gender;
  String? dateOfBirth;
  bool? isVerified;
  bool? isResetPassword;
  bool? canResetPassword;
  bool? isResentOtp;
  dynamic lastLoginAt;
  bool? isSocial;
  dynamic socialProvider;
  dynamic socialId;
  dynamic fcmToken;
  String? createdAt;
  String? updatedAt;

  User({
    this.location,
    this.id,
    this.name,
    this.email,
    this.phone,
    this.stripeAccountId,
    this.stripeCustomerId,
    this.primaryCurrency,
    this.isProfileCompleted,
    this.isEmailVerified,
    this.password,
    this.role,
    this.status,
    this.profileImage,
    this.gender,
    this.dateOfBirth,
    this.isVerified,
    this.isResetPassword,
    this.canResetPassword,
    this.isResentOtp,
    this.lastLoginAt,
    this.isSocial,
    this.socialProvider,
    this.socialId,
    this.fcmToken,
    this.createdAt,
    this.updatedAt,
  });

  User.fromJson(Map<String, dynamic> json) {
    location = json['location'] != null
        ? Location.fromJson(json['location'])
        : null;

    id = json['id'];
    name = json['name'];
    email = json['email'];
    phone = json['phone'];
    stripeAccountId = json['stripeAccountId'];
    stripeCustomerId = json['stripeCustomerId'];
    primaryCurrency = json['primaryCurrency'];
    isProfileCompleted = json['isProfileCompleted'];
    isEmailVerified = json['isEmailVerified'];
    password = json['password'];
    role = json['role'];
    status = json['status'];
    profileImage = json['profileImage'];
    gender = json['gender'];
    dateOfBirth = json['dateOfBirth'];
    isVerified = json['isVerified'];
    isResetPassword = json['isResetPassword'];
    canResetPassword = json['canResetPassword'];
    isResentOtp = json['isResentOtp'];
    lastLoginAt = json['lastLoginAt'];
    isSocial = json['isSocial'];
    socialProvider = json['socialProvider'];
    socialId = json['socialId'];
    fcmToken = json['fcmToken'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
  }

  Map<String, dynamic> toJson() => {
    'location': location?.toJson(),
    'id': id,
    'name': name,
    'email': email,
    'phone': phone,
    'stripeAccountId': stripeAccountId,
    'stripeCustomerId': stripeCustomerId,
    'primaryCurrency': primaryCurrency,
    'isProfileCompleted': isProfileCompleted,
    'isEmailVerified': isEmailVerified,
    'password': password,
    'role': role,
    'status': status,
    'profileImage': profileImage,
    'gender': gender,
    'dateOfBirth': dateOfBirth,
    'isVerified': isVerified,
    'isResetPassword': isResetPassword,
    'canResetPassword': canResetPassword,
    'isResentOtp': isResentOtp,
    'lastLoginAt': lastLoginAt,
    'isSocial': isSocial,
    'socialProvider': socialProvider,
    'socialId': socialId,
    'fcmToken': fcmToken,
    'createdAt': createdAt,
    'updatedAt': updatedAt,
  };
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
    latitude = (json['latitude'] as num?)?.toDouble();
    longitude = (json['longitude'] as num?)?.toDouble();
    address = json['address'];
    city = json['city'];
    state = json['state'];
    country = json['country'];
  }

  Map<String, dynamic> toJson() => {
    'latitude': latitude,
    'longitude': longitude,
    'address': address,
    'city': city,
    'state': state,
    'country': country,
  };
}
