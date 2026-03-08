class ServiceModel {
  final bool? success;
  final String? message;
  final List<ServiceData>? data;

  ServiceModel({this.success, this.message, this.data});

  factory ServiceModel.fromJson(Map<String, dynamic> json) {
    return ServiceModel(
      success: json['success'] as bool?,
      message: json['message'] as String?,
      data: (json['data'] as List?)
          ?.map((e) => ServiceData.fromJson(e))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'success': success,
      'message': message,
      'data': data?.map((e) => e.toJson()).toList(),
    };
  }
}

class ServiceData {
  final String? id;
  final String? professionalId;
  final String? title;
  final String? description;
  final String? category;
  final int? durationInMinutes;
  final List<String>? serviceLocations;
  final int? price;
  final bool? isActive;
  final String? createdAt;
  final String? updatedAt;
  final Professional? professional;

  ServiceData({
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
    this.professional,
  });

  factory ServiceData.fromJson(Map<String, dynamic> json) {
    return ServiceData(
      id: json['id'] as String?,
      professionalId: json['professionalId'] as String?,
      title: json['title'] as String?,
      description: json['description'] as String?,
      category: json['category'] as String?,
      durationInMinutes: json['durationInMinutes'] as int?,
      serviceLocations: (json['service_locations'] as List?)
          ?.map((e) => e.toString())
          .toList(),
      price: json['price'] as int?,
      isActive: json['isActive'] as bool?,
      createdAt: json['createdAt'] as String?,
      updatedAt: json['updatedAt'] as String?,
      professional: json['professional'] != null
          ? Professional.fromJson(json['professional'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'professionalId': professionalId,
      'title': title,
      'description': description,
      'category': category,
      'durationInMinutes': durationInMinutes,
      'service_locations': serviceLocations,
      'price': price,
      'isActive': isActive,
      'createdAt': createdAt,
      'updatedAt': updatedAt,
      'professional': professional?.toJson(),
    };
  }
}

class Professional {
  final String? id;
  final String? userId;
  final List<String>? specialization;
  final List<String>? workingDays;
  final String? startTime;
  final String? endTime;
  final String? bio;
  final int? experience;
  final int? rating;
  final int? totalReviews;
  final bool? isAvailable;
  final String? verification;
  final int? earnings;
  final String? createdAt;
  final String? updatedAt;
  final User? user;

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

  factory Professional.fromJson(Map<String, dynamic> json) {
    return Professional(
      id: json['id'] as String?,
      userId: json['userId'] as String?,
      specialization: (json['specialization'] as List?)
          ?.map((e) => e.toString())
          .toList(),
      workingDays: (json['workingDays'] as List?)
          ?.map((e) => e.toString())
          .toList(),
      startTime: json['startTime'] as String?,
      endTime: json['endTime'] as String?,
      bio: json['bio'] as String?,
      experience: json['experience'] as int?,
      rating: json['rating'] as int?,
      totalReviews: json['totalReviews'] as int?,
      isAvailable: json['isAvailable'] as bool?,
      verification: json['verification'] as String?,
      earnings: json['earnings'] as int?,
      createdAt: json['createdAt'] as String?,
      updatedAt: json['updatedAt'] as String?,
      user: json['user'] != null ? User.fromJson(json['user']) : null,
    );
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
      'user': user?.toJson(),
    };
  }
}

class User {
  final Location? location;
  final String? id;
  final String? name;
  final String? email;
  final String? phone;
  final String? role;
  final String? status;
  final String? profileImage;
  final String? gender;
  final String? dateOfBirth;
  final bool? isVerified;
  final bool? isSocial;
  final String? createdAt;
  final String? updatedAt;

  User({
    this.location,
    this.id,
    this.name,
    this.email,
    this.phone,
    this.role,
    this.status,
    this.profileImage,
    this.gender,
    this.dateOfBirth,
    this.isVerified,
    this.isSocial,
    this.createdAt,
    this.updatedAt,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      location:
          json['location'] != null ? Location.fromJson(json['location']) : null,
      id: json['id'] as String?,
      name: json['name'] as String?,
      email: json['email'] as String?,
      phone: json['phone'] as String?,
      role: json['role'] as String?,
      status: json['status'] as String?,
      profileImage: json['profileImage'] as String?,
      gender: json['gender'] as String?,
      dateOfBirth: json['dateOfBirth'] as String?,
      isVerified: json['isVerified'] as bool?,
      isSocial: json['isSocial'] as bool?,
      createdAt: json['createdAt'] as String?,
      updatedAt: json['updatedAt'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'location': location?.toJson(),
      'id': id,
      'name': name,
      'email': email,
      'phone': phone,
      'role': role,
      'status': status,
      'profileImage': profileImage,
      'gender': gender,
      'dateOfBirth': dateOfBirth,
      'isVerified': isVerified,
      'isSocial': isSocial,
      'createdAt': createdAt,
      'updatedAt': updatedAt,
    };
  }
}

class Location {
  final double? latitude;
  final double? longitude;
  final String? address;
  final String? city;
  final String? state;
  final String? country;

  Location({
    this.latitude,
    this.longitude,
    this.address,
    this.city,
    this.state,
    this.country,
  });

  factory Location.fromJson(Map<String, dynamic> json) {
    return Location(
      latitude: (json['latitude'] as num?)?.toDouble(),
      longitude: (json['longitude'] as num?)?.toDouble(),
      address: json['address'] as String?,
      city: json['city'] as String?,
      state: json['state'] as String?,
      country: json['country'] as String?,
    );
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