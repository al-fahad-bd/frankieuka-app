class GetBookingModel {
  bool? success;
  String? message;
  List<BookingData>? data;

  GetBookingModel({this.success, this.message, this.data});

  GetBookingModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    message = json['message'];

    if (json['data'] != null) {
      data = [];
      json['data'].forEach((v) {
        data!.add(BookingData.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> map = {};
    map['success'] = success;
    map['message'] = message;

    if (data != null) {
      map['data'] = data!.map((v) => v.toJson()).toList();
    }

    return map;
  }
}

class BookingData {
  Location? location;
  String? id;
  String? clientId;
  String? professionalProfileId;
  String? status;
  String? scheduledAt;
  String? completedAt;
  String? locationType;
  String? notes;
  int? totalAmountCents;
  String? paymentStatus;
  String? createdAt;
  String? updatedAt;
  List<Items>? items;
  Client? client;
  ProfessionalProfile? professionalProfile;

  BookingData({
    this.location,
    this.id,
    this.clientId,
    this.professionalProfileId,
    this.status,
    this.scheduledAt,
    this.completedAt,
    this.locationType,
    this.notes,
    this.totalAmountCents,
    this.paymentStatus,
    this.createdAt,
    this.updatedAt,
    this.items,
    this.client,
    this.professionalProfile,
  });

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

    if (json['items'] != null) {
      items = [];
      json['items'].forEach((v) {
        items!.add(Items.fromJson(v));
      });
    }

    client = json['client'] != null ? Client.fromJson(json['client']) : null;

    professionalProfile = json['professionalProfile'] != null
        ? ProfessionalProfile.fromJson(json['professionalProfile'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> map = {};

    if (location != null) {
      map['location'] = location!.toJson();
    }

    map['id'] = id;
    map['clientId'] = clientId;
    map['professionalProfileId'] = professionalProfileId;
    map['status'] = status;
    map['scheduledAt'] = scheduledAt;
    map['completedAt'] = completedAt;
    map['locationType'] = locationType;
    map['notes'] = notes;
    map['totalAmountCents'] = totalAmountCents;
    map['paymentStatus'] = paymentStatus;
    map['createdAt'] = createdAt;
    map['updatedAt'] = updatedAt;

    if (items != null) {
      map['items'] = items!.map((v) => v.toJson()).toList();
    }

    if (client != null) {
      map['client'] = client!.toJson();
    }

    if (professionalProfile != null) {
      map['professionalProfile'] = professionalProfile!.toJson();
    }

    return map;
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
    final Map<String, dynamic> map = {};
    map['latitude'] = latitude;
    map['longitude'] = longitude;
    map['address'] = address;
    map['city'] = city;
    map['state'] = state;
    map['country'] = country;
    return map;
  }
}

class Items {
  String? id;
  String? bookingId;
  String? serviceId;
  String? title;
  int? price;
  int? durationInMinutes;
  String? createdAt;

  Items({
    this.id,
    this.bookingId,
    this.serviceId,
    this.title,
    this.price,
    this.durationInMinutes,
    this.createdAt,
  });

  Items.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    bookingId = json['bookingId'];
    serviceId = json['serviceId'];
    title = json['title'];
    price = json['price'];
    durationInMinutes = json['durationInMinutes'];
    createdAt = json['createdAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> map = {};
    map['id'] = id;
    map['bookingId'] = bookingId;
    map['serviceId'] = serviceId;
    map['title'] = title;
    map['price'] = price;
    map['durationInMinutes'] = durationInMinutes;
    map['createdAt'] = createdAt;
    return map;
  }
}

class Client {
  Location? location;
  String? id;
  String? name;
  String? email;
  String? phone;
  String? stripeCustomerId;
  bool? isEmailVerified;
  String? role;
  String? status;
  String? profileImage;
  String? gender;
  String? dateOfBirth;
  String? createdAt;
  String? updatedAt;

  Client({
    this.location,
    this.id,
    this.name,
    this.email,
    this.phone,
    this.stripeCustomerId,
    this.isEmailVerified,
    this.role,
    this.status,
    this.profileImage,
    this.gender,
    this.dateOfBirth,
    this.createdAt,
    this.updatedAt,
  });

  Client.fromJson(Map<String, dynamic> json) {
    location =
        json['location'] != null ? Location.fromJson(json['location']) : null;

    id = json['id'];
    name = json['name'];
    email = json['email'];
    phone = json['phone'];
    stripeCustomerId = json['stripeCustomerId'];
    isEmailVerified = json['isEmailVerified'];
    role = json['role'];
    status = json['status'];
    profileImage = json['profileImage'];
    gender = json['gender'];
    dateOfBirth = json['dateOfBirth'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> map = {};

    if (location != null) {
      map['location'] = location!.toJson();
    }

    map['id'] = id;
    map['name'] = name;
    map['email'] = email;
    map['phone'] = phone;
    map['stripeCustomerId'] = stripeCustomerId;
    map['isEmailVerified'] = isEmailVerified;
    map['role'] = role;
    map['status'] = status;
    map['profileImage'] = profileImage;
    map['gender'] = gender;
    map['dateOfBirth'] = dateOfBirth;
    map['createdAt'] = createdAt;
    map['updatedAt'] = updatedAt;

    return map;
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
  User? user;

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
    this.user,
  });

  ProfessionalProfile.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    userId = json['userId'];
    specialization = json['specialization']?.cast<String>();
    workingDays = json['workingDays']?.cast<String>();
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

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> map = {};

    map['id'] = id;
    map['userId'] = userId;
    map['specialization'] = specialization;
    map['workingDays'] = workingDays;
    map['startTime'] = startTime;
    map['endTime'] = endTime;
    map['bio'] = bio;
    map['experience'] = experience;
    map['rating'] = rating;
    map['totalReviews'] = totalReviews;
    map['isAvailable'] = isAvailable;
    map['verification'] = verification;
    map['earnings'] = earnings;
    map['createdAt'] = createdAt;
    map['updatedAt'] = updatedAt;

    if (user != null) {
      map['user'] = user!.toJson();
    }

    return map;
  }
}

class User {
  Location? location;
  String? id;
  String? name;
  String? email;
  String? phone;
  String? profileImage;

  User({
    this.location,
    this.id,
    this.name,
    this.email,
    this.phone,
    this.profileImage,
  });

  User.fromJson(Map<String, dynamic> json) {
    location =
        json['location'] != null ? Location.fromJson(json['location']) : null;

    id = json['id'];
    name = json['name'];
    email = json['email'];
    phone = json['phone'];
    profileImage = json['profileImage'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> map = {};

    if (location != null) {
      map['location'] = location!.toJson();
    }

    map['id'] = id;
    map['name'] = name;
    map['email'] = email;
    map['phone'] = phone;
    map['profileImage'] = profileImage;

    return map;
  }
}