class DashboardModel {
  bool? success;
  String? message;
  DashboardData? data;

  DashboardModel({this.success, this.message, this.data});

  DashboardModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    message = json['message'];
    data =
        json['data'] != null ? DashboardData.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() => {
        'success': success,
        'message': message,
        'data': data?.toJson(),
      };
}

/* ---------------- DASHBOARD DATA ---------------- */

class DashboardData {
  Stats? stats;
  Bookings? bookings;

  DashboardData({this.stats, this.bookings});

  DashboardData.fromJson(Map<String, dynamic> json) {
    stats = json['stats'] != null ? Stats.fromJson(json['stats']) : null;
    bookings =
        json['bookings'] != null ? Bookings.fromJson(json['bookings']) : null;
  }

  Map<String, dynamic> toJson() => {
        'stats': stats?.toJson(),
        'bookings': bookings?.toJson(),
      };
}

/* ---------------- STATS ---------------- */

class Stats {
  int? pendingCount;
  int? todaysBookingCount;
  int? thisWeekEarning;
  int? rating;
  int? totalReviews;
  String? illustrationImage;

  Stats.fromJson(Map<String, dynamic> json) {
    pendingCount = json['pendingCount'];
    todaysBookingCount = json['todaysBookingCount'];
    thisWeekEarning = json['thisWeekEarning'];
    rating = json['rating'];
    totalReviews = json['totalReviews'];
    illustrationImage = json['illustrationImage'];
  }

  Map<String, dynamic> toJson() => {
        'pendingCount': pendingCount,
        'todaysBookingCount': todaysBookingCount,
        'thisWeekEarning': thisWeekEarning,
        'rating': rating,
        'totalReviews': totalReviews,
        'illustrationImage': illustrationImage,
      };
}

/* ---------------- BOOKINGS ---------------- */

class Bookings {
  BookingList? pending;
  BookingList? upcoming;
  BookingList? past;

  Bookings.fromJson(Map<String, dynamic> json) {
    pending =
        json['pending'] != null ? BookingList.fromJson(json['pending']) : null;
    upcoming =
        json['upcoming'] != null ? BookingList.fromJson(json['upcoming']) : null;
    past = json['past'] != null ? BookingList.fromJson(json['past']) : null;
  }

  Map<String, dynamic> toJson() => {
        'pending': pending?.toJson(),
        'upcoming': upcoming?.toJson(),
        'past': past?.toJson(),
      };
}

/* ---------------- BOOKING LIST ---------------- */

class BookingList {
  List<Booking>? data;
  Meta? meta;

  BookingList.fromJson(Map<String, dynamic> json) {
    if (json['data'] != null) {
      data = (json['data'] as List)
          .map((e) => Booking.fromJson(e))
          .toList();
    }
    meta = json['meta'] != null ? Meta.fromJson(json['meta']) : null;
  }

  Map<String, dynamic> toJson() => {
        'data': data?.map((e) => e.toJson()).toList(),
        'meta': meta?.toJson(),
      };
}

/* ---------------- BOOKING ITEM ---------------- */

class Booking {
  String? id;
  String? invoiceNumber;
  String? status;
  String? scheduledAt;
  String? createdAt;
  Client? client;
  List<Service>? services;
  int? totalAmount;
  String? paymentStatus;
  Location? location;
  String? notes;

  Booking.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    invoiceNumber = json['invoiceNumber'];
    status = json['status'];
    scheduledAt = json['scheduledAt'];
    createdAt = json['createdAt'];
    client =
        json['client'] != null ? Client.fromJson(json['client']) : null;

    if (json['services'] != null) {
      services =
          (json['services'] as List).map((e) => Service.fromJson(e)).toList();
    }

    totalAmount = json['totalAmount'];
    paymentStatus = json['paymentStatus'];
    location =
        json['location'] != null ? Location.fromJson(json['location']) : null;
    notes = json['notes'];
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'invoiceNumber': invoiceNumber,
        'status': status,
        'scheduledAt': scheduledAt,
        'createdAt': createdAt,
        'client': client?.toJson(),
        'services': services?.map((e) => e.toJson()).toList(),
        'totalAmount': totalAmount,
        'paymentStatus': paymentStatus,
        'location': location?.toJson(),
        'notes': notes,
      };
}

/* ---------------- CLIENT ---------------- */

class Client {
  String? id;
  String? name;
  String? profileImage;

  Client.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    profileImage = json['profileImage'];
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'profileImage': profileImage,
      };
}

/* ---------------- SERVICE ---------------- */

class Service {
  String? title;
  int? price;
  int? duration;

  Service.fromJson(Map<String, dynamic> json) {
    title = json['title'];
    price = json['price'];
    duration = json['duration'];
  }

  Map<String, dynamic> toJson() => {
        'title': title,
        'price': price,
        'duration': duration,
      };
}

/* ---------------- LOCATION ---------------- */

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

/* ---------------- META ---------------- */

class Meta {
  int? page;
  int? limit;
  int? total;
  int? pages;
  String? sortBy;
  String? sortOrder;

  Meta.fromJson(Map<String, dynamic> json) {
    page = json['page'];
    limit = json['limit'];
    total = json['total'];
    pages = json['pages'];
    sortBy = json['sortBy'];
    sortOrder = json['sortOrder'];
  }

  Map<String, dynamic> toJson() => {
        'page': page,
        'limit': limit,
        'total': total,
        'pages': pages,
        'sortBy': sortBy,
        'sortOrder': sortOrder,
      };
}