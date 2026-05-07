class GetBookingModel {
  bool? success;
  String? message;
  List<BookingData>? data;

  GetBookingModel({this.success, this.message, this.data});

  GetBookingModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    message = json['message'];

    data = json['data'] != null
        ? List<BookingData>.from(json['data'].map((v) => BookingData.fromJson(v)))
        : [];
  }

  Map<String, dynamic> toJson() => {
        'success': success,
        'message': message,
        'data': data?.map((v) => v.toJson()).toList(),
      };
}

class BookingData {
  Location? location;
  String? id;
  String? clientId;
  String? professionalProfileId;
  String? status;
  String? scheduledAt;
  dynamic completedAt;
  String? locationType;
  String? notes;
  num? totalAmountCents;
  String? paymentStatus;
  String? createdAt;
  String? updatedAt;
  List<Items>? items;
  Client? client;
  ProfessionalProfile? professionalProfile;

  BookingData.fromJson(Map<String, dynamic> json) {
    location =
        json['location'] != null ? Location.fromJson(json['location']) : null;

    id = json['id'];
    clientId = json['clientId'];
    professionalProfileId = json['professionalProfileId'];
    status = json['status'];
    scheduledAt = json['scheduledAt'];
    completedAt = json['completedAt'];
    locationType = json['locationType'];
    notes = json['notes'];
    totalAmountCents = json['totalAmountCents'];
    paymentStatus = json['paymentStatus'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];

    items = json['items'] != null
        ? List<Items>.from(json['items'].map((v) => Items.fromJson(v)))
        : [];

    client =
        json['client'] != null ? Client.fromJson(json['client']) : null;

    professionalProfile = json['professionalProfile'] != null
        ? ProfessionalProfile.fromJson(json['professionalProfile'])
        : null;
  }

  Map<String, dynamic> toJson() => {
        'location': location?.toJson(),
        'id': id,
        'clientId': clientId,
        'professionalProfileId': professionalProfileId,
        'status': status,
        'scheduledAt': scheduledAt,
        'completedAt': completedAt,
        'locationType': locationType,
        'notes': notes,
        'totalAmountCents': totalAmountCents,
        'paymentStatus': paymentStatus,
        'createdAt': createdAt,
        'updatedAt': updatedAt,
        'items': items?.map((v) => v.toJson()).toList(),
        'client': client?.toJson(),
        'professionalProfile': professionalProfile?.toJson(),
      };
}

class Location {
  double? latitude;
  double? longitude;
  String? address;
  String? city;
  String? state;
  String? country;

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

class Items {
  String? id;
  String? bookingId;
  String? serviceId;
  String? title;
  num? price;
  String? currency;
  num? durationInMinutes;
  String? createdAt;

  Items.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    bookingId = json['bookingId'];
    serviceId = json['serviceId'];
    title = json['title'];
    price = json['price'];
    currency = json['currency'];
    durationInMinutes = json['durationInMinutes'];
    createdAt = json['createdAt'];
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'bookingId': bookingId,
        'serviceId': serviceId,
        'title': title,
        'price': price,
        'currency': currency,
        'durationInMinutes': durationInMinutes,
        'createdAt': createdAt,
      };
}

class Client {
  Location? location;
  String? id;
  String? name;
  String? email;
  String? phone;

  dynamic stripeAccountId;
  dynamic stripeCustomerId;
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

  Client.fromJson(Map<String, dynamic> json) {
    location =
        json['location'] != null ? Location.fromJson(json['location']) : null;

    id = json['id'];
    name = json['name'];
    email = json['email'];
    phone = json['phone'];

    stripeAccountId = json['stripeAccountId'];
    stripeCustomerId = json['stripeCustomerId'];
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

class ProfessionalProfile {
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

  ProfessionalProfile.fromJson(Map<String, dynamic> json) {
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

  User.fromJson(Map<String, dynamic> json) {
    location =
        json['location'] != null ? Location.fromJson(json['location']) : null;

    id = json['id'];
    name = json['name'];
    email = json['email'];
    phone = json['phone'];
  }

  Map<String, dynamic> toJson() => {
        'location': location?.toJson(),
        'id': id,
        'name': name,
        'email': email,
        'phone': phone,
      };
}
