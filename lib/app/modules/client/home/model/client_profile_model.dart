class ClientProfileModel {
  bool? success;
  String? message;
  UserData? data;

  ClientProfileModel({this.success, this.message, this.data});

  ClientProfileModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    message = json['message'];
    data = json['data'] != null ? UserData.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> dataMap = {};
    dataMap['success'] = success;
    dataMap['message'] = message;
    if (data != null) {
      dataMap['data'] = data!.toJson();
    }
    return dataMap;
  }
}

class UserData {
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
  dynamic professionalProfile;
  ClientProfile? clientProfile;

  UserData({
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

  UserData.fromJson(Map<String, dynamic> json) {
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
    professionalProfile = json['professionalProfile'];
    clientProfile = json['clientProfile'] != null
        ? ClientProfile.fromJson(json['clientProfile'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> dataMap = {};
    if (location != null) {
      dataMap['location'] = location!.toJson();
    }
    dataMap['id'] = id;
    dataMap['name'] = name;
    dataMap['email'] = email;
    dataMap['phone'] = phone;
    dataMap['stripeAccountId'] = stripeAccountId;
    dataMap['stripeCustomerId'] = stripeCustomerId;
    dataMap['isEmailVerified'] = isEmailVerified;
    dataMap['password'] = password;
    dataMap['role'] = role;
    dataMap['status'] = status;
    dataMap['profileImage'] = profileImage;
    dataMap['gender'] = gender;
    dataMap['dateOfBirth'] = dateOfBirth;
    dataMap['isVerified'] = isVerified;
    dataMap['isResetPassword'] = isResetPassword;
    dataMap['canResetPassword'] = canResetPassword;
    dataMap['isResentOtp'] = isResentOtp;
    dataMap['lastLoginAt'] = lastLoginAt;
    dataMap['isSocial'] = isSocial;
    dataMap['socialProvider'] = socialProvider;
    dataMap['socialId'] = socialId;
    dataMap['fcmToken'] = fcmToken;
    dataMap['createdAt'] = createdAt;
    dataMap['updatedAt'] = updatedAt;
    if (clientProfile != null) {
      dataMap['clientProfile'] = clientProfile!.toJson();
    }
    return dataMap;
  }
}

class Location {
  double? latitude;
  double? longitude;
  String? address;
  String? city;
  String? state;
  String? country;

  Location(
      {this.latitude,
      this.longitude,
      this.address,
      this.city,
      this.state,
      this.country});

  Location.fromJson(Map<String, dynamic> json) {
    latitude = json['latitude']?.toDouble();
    longitude = json['longitude']?.toDouble();
    address = json['address'];
    city = json['city'];
    state = json['state'];
    country = json['country'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['latitude'] = latitude;
    data['longitude'] = longitude;
    data['address'] = address;
    data['city'] = city;
    data['state'] = state;
    data['country'] = country;
    return data;
  }
}

class ClientProfile {
  String? id;
  String? userId;
  Map<String, dynamic>? preferences;
  List<dynamic>? favoriteProfessionals;

  ClientProfile(
      {this.id, this.userId, this.preferences, this.favoriteProfessionals});

  ClientProfile.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    userId = json['userId'];
    preferences = json['preferences'];
    favoriteProfessionals = json['favoriteProfessionals'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['id'] = id;
    data['userId'] = userId;
    data['preferences'] = preferences;
    data['favoriteProfessionals'] = favoriteProfessionals;
    return data;
  }
}