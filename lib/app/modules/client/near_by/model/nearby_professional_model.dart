class NearbyProfessionalResponse {
  final bool? success;
  final String? message;
  final List<NearbyProfessionalData>? data;

  NearbyProfessionalResponse({this.success, this.message, this.data});

  factory NearbyProfessionalResponse.fromJson(Map<String, dynamic> json) {
    List<dynamic>? rawList;
    if (json['data'] is List) {
      rawList = json['data'];
    } else if (json['data'] is Map) {
      final mapData = json['data'] as Map<String, dynamic>;
      if (mapData['professionals'] is List) {
        rawList = mapData['professionals'];
      } else if (mapData['data'] is List) {
        rawList = mapData['data'];
      } else if (mapData['result'] is List) {
        rawList = mapData['result'];
      } else {
        rawList = [mapData];
      }
    }

    return NearbyProfessionalResponse(
      success: json['success'],
      message: json['message'],
      data: rawList?.map((i) => NearbyProfessionalData.fromJson(
                    Map<String, dynamic>.from(i),
                  ))
              .toList(),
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
    final Map<String, dynamic> item = (json['profile'] is Map<String, dynamic>)
        ? json['profile']
        : json;

    NearbyUser? userObj;
    if (item['user'] is Map<String, dynamic>) {
      userObj = NearbyUser.fromJson(item['user']);
    } else if (json['user'] is Map<String, dynamic>) {
      userObj = NearbyUser.fromJson(json['user']);
    }

    if (userObj != null &&
        (userObj.location?.latitude == null ||
            userObj.location?.longitude == null)) {
      final locJson = item['location'] ?? json['location'];
      if (locJson is Map<String, dynamic>) {
        userObj = NearbyUser(
          id: userObj.id,
          name: userObj.name,
          profileImage: userObj.profileImage,
          location: NearbyLocation.fromJson(locJson),
        );
      }
    } else if (userObj == null) {
      final locJson = item['location'] ?? json['location'];
      if (locJson is Map<String, dynamic>) {
        userObj = NearbyUser(
          id: item['userId'] ?? json['userId'],
          name: item['name'] ?? json['name'],
          profileImage: item['profileImage'] ?? json['profileImage'],
          location: NearbyLocation.fromJson(locJson),
        );
      }
    }

    return NearbyProfessionalData(
      id: item['id'] ?? json['id'],
      userId: item['userId'] ?? json['userId'],
      specialization: item['specialization'] != null
          ? List<String>.from(item['specialization'])
          : (json['specialization'] != null
              ? List<String>.from(json['specialization'])
              : null),
      workingDays: item['workingDays'] != null
          ? List<String>.from(item['workingDays'])
          : (json['workingDays'] != null
              ? List<String>.from(json['workingDays'])
              : null),
      startTime: item['startTime'] ?? json['startTime'],
      endTime: item['endTime'] ?? json['endTime'],
      bio: item['bio'] ?? json['bio'],
      experience: item['experience'] ?? json['experience'],
      rating: item['rating'] ?? json['rating'],
      totalReviews: item['totalReviews'] ?? json['totalReviews'],
      isAvailable: item['isAvailable'] ?? json['isAvailable'],
      verification: item['verification'] ?? json['verification'],
      earnings: item['earnings'] ?? json['earnings'],
      createdAt: item['createdAt'] ?? json['createdAt'],
      updatedAt: item['updatedAt'] ?? json['updatedAt'],
      user: userObj,
      distance: json['distance'] ?? item['distance'],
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
      id: json['id'] ?? json['_id'],
      name: json['name'],
      profileImage: json['profileImage'] ?? json['image'],
      location: json['location'] != null
          ? NearbyLocation.fromJson(json['location'])
          : null,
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

  NearbyLocation({
    this.latitude,
    this.longitude,
    this.address,
    this.city,
    this.state,
    this.country,
  });

  factory NearbyLocation.fromJson(Map<String, dynamic> json) {
    double? lat;
    double? lng;

    if (json['latitude'] != null) {
      lat = double.tryParse(json['latitude'].toString());
    }
    if (json['longitude'] != null) {
      lng = double.tryParse(json['longitude'].toString());
    }

    if ((lat == null || lng == null) &&
        json['coordinates'] is List &&
        (json['coordinates'] as List).length >= 2) {
      lng = double.tryParse(json['coordinates'][0].toString());
      lat = double.tryParse(json['coordinates'][1].toString());
    }

    return NearbyLocation(
      latitude: lat,
      longitude: lng,
      address: json['address'],
      city: json['city'],
      state: json['state'],
      country: json['country'],
    );
  }
}
