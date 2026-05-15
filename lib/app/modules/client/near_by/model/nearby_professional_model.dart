class NearbyProfessionalResponse {
  final bool? success;
  final String? message;
  final List<NearbyProfessionalData>? data;

  NearbyProfessionalResponse({this.success, this.message, this.data});

  factory NearbyProfessionalResponse.fromJson(Map<String, dynamic> json) {
    return NearbyProfessionalResponse(
      success: json['success'],
      message: json['message'],
      data: json['data'] != null
          ? (json['data'] as List).map((i) => NearbyProfessionalData.fromJson(i)).toList()
          : null,
    );
  }
}

class NearbyProfessionalData {
  final String? id;
  final String? userId;
  final List<String>? specialization;
  final List<String>? workingDays;
  final String? startTime;
  final String? endTime;
  final String? bio;
  final num? experience;
  final num? rating;
  final num? totalReviews;
  final bool? isAvailable;
  final String? verification;
  final num? earnings;
  final String? createdAt;
  final String? updatedAt;
  final NearbyUser? user;
  final num? distance;

  NearbyProfessionalData({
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
    this.distance,
  });

  factory NearbyProfessionalData.fromJson(Map<String, dynamic> json) {
    return NearbyProfessionalData(
      id: json['id'],
      userId: json['userId'],
      specialization: json['specialization'] != null ? List<String>.from(json['specialization']) : null,
      workingDays: json['workingDays'] != null ? List<String>.from(json['workingDays']) : null,
      startTime: json['startTime'],
      endTime: json['endTime'],
      bio: json['bio'],
      experience: json['experience'],
      rating: json['rating'],
      totalReviews: json['totalReviews'],
      isAvailable: json['isAvailable'],
      verification: json['verification'],
      earnings: json['earnings'],
      createdAt: json['createdAt'],
      updatedAt: json['updatedAt'],
      user: json['user'] != null ? NearbyUser.fromJson(json['user']) : null,
      distance: json['distance'],
    );
  }
}

class NearbyUser {
  final String? id;
  final String? name;
  final String? profileImage;
  final NearbyLocation? location;

  NearbyUser({this.id, this.name, this.profileImage, this.location});

  factory NearbyUser.fromJson(Map<String, dynamic> json) {
    return NearbyUser(
      id: json['id'],
      name: json['name'],
      profileImage: json['profileImage'],
      location: json['location'] != null ? NearbyLocation.fromJson(json['location']) : null,
    );
  }
}

class NearbyLocation {
  final double? latitude;
  final double? longitude;
  final String? address;
  final String? city;
  final String? state;
  final String? country;

  NearbyLocation({this.latitude, this.longitude, this.address, this.city, this.state, this.country});

  factory NearbyLocation.fromJson(Map<String, dynamic> json) {
    return NearbyLocation(
      latitude: json['latitude']?.toDouble(),
      longitude: json['longitude']?.toDouble(),
      address: json['address'],
      city: json['city'],
      state: json['state'],
      country: json['country'],
    );
  }
}
