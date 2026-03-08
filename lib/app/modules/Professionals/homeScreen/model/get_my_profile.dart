// get_my_profile_model.dart

class GetMyProfile {
  bool? success;
  String? message;
  Data? data;

  GetMyProfile({this.success, this.message, this.data});

  GetMyProfile.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    message = json['message'];
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    return {
      'success': success,
      'message': message,
      'data': data?.toJson(),
    };
  }
}

class Data {
  Location? location;
  String? id;
  String? name;
  String? email;
  String? phone;
  String? stripeAccountId;
  String? stripeCustomerId;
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
  String? lastLoginAt;
  bool? isSocial;
  String? socialProvider;
  String? socialId;
  String? fcmToken;
  String? createdAt;
  String? updatedAt;
  ProfessionalProfile? professionalProfile;
  dynamic clientProfile;

  Data({
    this.location,
    this.id,
    this.name,
    this.email,
    this.phone,
    this.stripeAccountId,
    this.stripeCustomerId,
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
    this.professionalProfile,
    this.clientProfile,
  });

  Data.fromJson(Map<String, dynamic> json) {
    location =
        json['location'] != null ? Location.fromJson(json['location']) : null;
    id = json['id'];
    name = json['name'];
    email = json['email'];
    phone = json['phone'];
    stripeAccountId = json['stripeAccountId'];
    stripeCustomerId = json['stripeCustomerId'];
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
    professionalProfile = json['professionalProfile'] != null
        ? ProfessionalProfile.fromJson(json['professionalProfile'])
        : null;
    clientProfile = json['clientProfile'];
  }

  Map<String, dynamic> toJson() {
    return {
      'location': location?.toJson(),
      'id': id,
      'name': name,
      'email': email,
      'phone': phone,
      'stripeAccountId': stripeAccountId,
      'stripeCustomerId': stripeCustomerId,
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
      'professionalProfile': professionalProfile?.toJson(),
      'clientProfile': clientProfile,
    };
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
    latitude = json['latitude'] != null
        ? double.tryParse(json['latitude'].toString())
        : null;
    longitude = json['longitude'] != null
        ? double.tryParse(json['longitude'].toString())
        : null;
    address = json['address'];
    city = json['city'];
    state = json['state'];
    country = json['country'];
  }

  Map<String, dynamic> toJson() {
    return {
      'latitude': latitude,
      'longitude': longitude,
      'address': address,
      'city': city,
      'state': state,
      'country': country,
    };
  }
}

class ProfessionalProfile {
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
  List<Media>? media;

  ProfessionalProfile({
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
    this.media,
  });

  ProfessionalProfile.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    userId = json['userId'];
    specialization =
        json['specialization']?.cast<String>();
    workingDays =
        json['workingDays']?.cast<String>();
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
    if (json['media'] != null) {
      media = (json['media'] as List)
          .map((e) => Media.fromJson(e))
          .toList();
    }
  }

  Map<String, dynamic> toJson() {
    return {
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
      'media': media?.map((e) => e.toJson()).toList(),
    };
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
      'id': id,
      'mediaUrl': mediaUrl,
      'uploadedAt': uploadedAt,
      'profileId': profileId,
    };
  }
}