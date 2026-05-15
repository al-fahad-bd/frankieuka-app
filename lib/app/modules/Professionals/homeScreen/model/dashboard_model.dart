class DashboardModel {
  bool? success;
  String? message;
  Data? data;

  DashboardModel({this.success, this.message, this.data});

  DashboardModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    message = json['message'];
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    return {'success': success, 'message': message, 'data': data?.toJson()};
  }
}

class Data {
  Stats? stats;
  List<BookingItem>? bookings;

  Data({this.stats, this.bookings});

  Data.fromJson(Map<String, dynamic> json) {
    stats = json['stats'] != null ? Stats.fromJson(json['stats']) : null;
    if (json['bookings'] != null) {
      bookings = <BookingItem>[];
      json['bookings'].forEach((v) {
        bookings!.add(BookingItem.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    return {
      'stats': stats?.toJson(),
      'bookings': bookings?.map((v) => v.toJson()).toList(),
    };
  }
}

class Stats {
  int? pendingCount;
  int? todaysBookingCount;
  int? thisWeekEarning;
  double? rating;
  int? totalReviews;
  String? illustrationImage;

  Stats({
    this.pendingCount,
    this.todaysBookingCount,
    this.thisWeekEarning,
    this.rating,
    this.totalReviews,
    this.illustrationImage,
  });

  Stats.fromJson(Map<String, dynamic> json) {
    pendingCount = json['pendingCount'];
    todaysBookingCount = json['todaysBookingCount'];
    thisWeekEarning = json['thisWeekEarning'];
    rating = json['rating'] != null ? double.tryParse(json['rating'].toString()) : null;
    totalReviews = json['totalReviews'];
    illustrationImage = json['illustrationImage'];
  }

  Map<String, dynamic> toJson() {
    return {
      'pendingCount': pendingCount,
      'todaysBookingCount': todaysBookingCount,
      'thisWeekEarning': thisWeekEarning,
      'rating': rating,
      'totalReviews': totalReviews,
      'illustrationImage': illustrationImage,
    };
  }
}

class BookingItem {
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
  Client? client;
  List<ServiceItem>? items;

  // Helpers for UI compatibility
  String? get invoiceNumber => id; 
  List<ServiceItem>? get services => items;
  int? get totalamountCents => totalAmountCents;

  BookingItem({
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
    this.client,
    this.items,
  });

  BookingItem.fromJson(Map<String, dynamic> json) {
    location = json['location'] != null ? Location.fromJson(json['location']) : null;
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
    client = json['client'] != null ? Client.fromJson(json['client']) : null;
    if (json['items'] != null) {
      items = <ServiceItem>[];
      json['items'].forEach((v) {
        items!.add(ServiceItem.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    return {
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
      'client': client?.toJson(),
      'items': items?.map((v) => v.toJson()).toList(),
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

  Location({this.latitude, this.longitude, this.address, this.city, this.state, this.country});

  Location.fromJson(Map<String, dynamic> json) {
    latitude = json['latitude'] != null ? double.tryParse(json['latitude'].toString()) : null;
    longitude = json['longitude'] != null ? double.tryParse(json['longitude'].toString()) : null;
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

class Client {
  String? id;
  String? name;
  String? profileImage;

  Client({this.id, this.name, this.profileImage});

  Client.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    profileImage = json['profileImage'];
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'name': name, 'profileImage': profileImage};
  }
}

class ServiceItem {
  String? id;
  String? bookingId;
  String? serviceId;
  String? title;
  int? price;
  String? currency;
  int? durationInMinutes;
  String? createdAt;

  // Helpers for UI compatibility
  int? get duration => durationInMinutes;

  ServiceItem({
    this.id,
    this.bookingId,
    this.serviceId,
    this.title,
    this.price,
    this.currency,
    this.durationInMinutes,
    this.createdAt,
  });

  ServiceItem.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    bookingId = json['bookingId'];
    serviceId = json['serviceId'];
    title = json['title'];
    price = json['price'];
    currency = json['currency'];
    durationInMinutes = json['durationInMinutes'];
    createdAt = json['createdAt'];
  }

  Map<String, dynamic> toJson() {
    return {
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
}
