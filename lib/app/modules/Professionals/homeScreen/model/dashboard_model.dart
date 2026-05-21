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
  BookingsGroup? bookings;

  Data({this.stats, this.bookings});

  Data.fromJson(Map<String, dynamic> json) {
    stats = json['stats'] != null ? Stats.fromJson(json['stats']) : null;
    bookings = json['bookings'] != null ? BookingsGroup.fromJson(json['bookings']) : null;
  }

  Map<String, dynamic> toJson() {
    return {
      'stats': stats?.toJson(),
      'bookings': bookings?.toJson(),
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
    pendingCount = json['pendingCount'] != null ? (json['pendingCount'] is num ? (json['pendingCount'] as num).toInt() : int.tryParse(json['pendingCount'].toString())) : null;
    todaysBookingCount = json['todaysBookingCount'] != null ? (json['todaysBookingCount'] is num ? (json['todaysBookingCount'] as num).toInt() : int.tryParse(json['todaysBookingCount'].toString())) : null;
    thisWeekEarning = json['thisWeekEarning'] != null ? (json['thisWeekEarning'] is num ? (json['thisWeekEarning'] as num).toInt() : int.tryParse(json['thisWeekEarning'].toString())) : null;
    rating = json['rating'] != null ? double.tryParse(json['rating'].toString()) : null;
    totalReviews = json['totalReviews'] != null ? (json['totalReviews'] is num ? (json['totalReviews'] as num).toInt() : int.tryParse(json['totalReviews'].toString())) : null;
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

class BookingsGroup {
  PaginatedBookings? pending;
  PaginatedBookings? upcoming;
  PaginatedBookings? past;

  BookingsGroup({this.pending, this.upcoming, this.past});

  BookingsGroup.fromJson(Map<String, dynamic> json) {
    pending = json['pending'] != null ? PaginatedBookings.fromJson(json['pending']) : null;
    upcoming = json['upcoming'] != null ? PaginatedBookings.fromJson(json['upcoming']) : null;
    past = json['past'] != null ? PaginatedBookings.fromJson(json['past']) : null;
  }

  Map<String, dynamic> toJson() {
    return {
      'pending': pending?.toJson(),
      'upcoming': upcoming?.toJson(),
      'past': past?.toJson(),
    };
  }

  List<BookingItem> get allBookingsList {
    final list = <BookingItem>[];
    if (pending?.data != null) list.addAll(pending!.data!);
    if (upcoming?.data != null) list.addAll(upcoming!.data!);
    if (past?.data != null) list.addAll(past!.data!);
    
    // De-duplicate bookings by ID to be perfectly safe
    final ids = <String>{};
    final uniqueList = <BookingItem>[];
    for (final item in list) {
      if (item.id != null && ids.add(item.id!)) {
        uniqueList.add(item);
      }
    }
    return uniqueList;
  }

  List<BookingItem> get filteredPendingBookings =>
      allBookingsList.where((b) => b.status?.toUpperCase() == 'PENDING').toList();

  List<BookingItem> get filteredUpcomingBookings =>
      allBookingsList.where((b) => b.status?.toUpperCase() == 'ACCEPTED' || b.status?.toUpperCase() == 'STARTED').toList();

  List<BookingItem> get filteredPastBookings =>
      allBookingsList.where((b) => b.status?.toUpperCase() == 'COMPLETED' || b.status?.toUpperCase() == 'DECLINED' || b.status?.toUpperCase() == 'CANCELED' || b.status?.toUpperCase() == 'CANCELLED').toList();
}

class PaginatedBookings {
  List<BookingItem>? data;
  Meta? meta;

  PaginatedBookings({this.data, this.meta});

  PaginatedBookings.fromJson(Map<String, dynamic> json) {
    if (json['data'] != null) {
      data = <BookingItem>[];
      json['data'].forEach((v) {
        data!.add(BookingItem.fromJson(v));
      });
    }
    meta = json['meta'] != null ? Meta.fromJson(json['meta']) : null;
  }

  Map<String, dynamic> toJson() {
    return {
      'data': data?.map((v) => v.toJson()).toList(),
      'meta': meta?.toJson(),
    };
  }
}

class Meta {
  int? page;
  int? limit;
  int? total;
  int? pages;
  String? sortBy;
  String? sortOrder;

  Meta({
    this.page,
    this.limit,
    this.total,
    this.pages,
    this.sortBy,
    this.sortOrder,
  });

  Meta.fromJson(Map<String, dynamic> json) {
    page = json['page'];
    limit = json['limit'];
    total = json['total'];
    pages = json['pages'];
    sortBy = json['sortBy'];
    sortOrder = json['sortOrder'];
  }

  Map<String, dynamic> toJson() {
    return {
      'page': page,
      'limit': limit,
      'total': total,
      'pages': pages,
      'sortBy': sortBy,
      'sortOrder': sortOrder,
    };
  }
}

class BookingItem {
  Location? location;
  String? id;
  String? invoiceNumberField;
  String? clientId;
  String? professionalProfileId;
  String? status;
  String? scheduledAt;
  String? completedAt;
  String? startedAt;
  String? locationType;
  String? notes;
  int? totalAmountCents;
  String? paymentStatus;
  String? createdAt;
  String? updatedAt;
  Client? client;
  List<ServiceItem>? items;

  // Helpers for UI compatibility
  String? get invoiceNumber => invoiceNumberField ?? id; 
  List<ServiceItem>? get services => items;
  int? get totalamountCents => totalAmountCents;

  BookingItem({
    this.location,
    this.id,
    this.invoiceNumberField,
    this.clientId,
    this.professionalProfileId,
    this.status,
    this.scheduledAt,
    this.completedAt,
    this.startedAt,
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
    invoiceNumberField = json['invoiceNumber'];
    clientId = json['clientId'];
    professionalProfileId = json['professionalProfileId'];
    status = json['status'];
    scheduledAt = json['scheduledAt'];
    completedAt = json['completedAt'];
    startedAt = json['startedAt'];
    locationType = json['locationType'];
    notes = json['notes'];
    totalAmountCents = json['totalamountCents'] != null 
        ? (json['totalamountCents'] is num ? (json['totalamountCents'] as num).toInt() : int.tryParse(json['totalamountCents'].toString()))
        : (json['totalAmountCents'] != null 
            ? (json['totalAmountCents'] is num ? (json['totalAmountCents'] as num).toInt() : int.tryParse(json['totalAmountCents'].toString()))
            : null);
    paymentStatus = json['paymentStatus'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    client = json['client'] != null ? Client.fromJson(json['client']) : null;
    
    final servicesJson = json['services'] ?? json['items'];
    if (servicesJson != null) {
      items = <ServiceItem>[];
      servicesJson.forEach((v) {
        items!.add(ServiceItem.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    return {
      'location': location?.toJson(),
      'id': id,
      'invoiceNumber': invoiceNumberField ?? id,
      'clientId': clientId,
      'professionalProfileId': professionalProfileId,
      'status': status,
      'scheduledAt': scheduledAt,
      'completedAt': completedAt,
      'startedAt': startedAt,
      'locationType': locationType,
      'notes': notes,
      'totalamountCents': totalAmountCents,
      'totalAmountCents': totalAmountCents,
      'paymentStatus': paymentStatus,
      'createdAt': createdAt,
      'updatedAt': updatedAt,
      'client': client?.toJson(),
      'services': items?.map((v) => v.toJson()).toList(),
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
    price = json['price'] != null 
        ? (json['price'] is num ? (json['price'] as num).toInt() : int.tryParse(json['price'].toString())) 
        : null;
    currency = json['currency'];
    durationInMinutes = json['durationInMinutes'] != null 
        ? (json['durationInMinutes'] is num ? (json['durationInMinutes'] as num).toInt() : int.tryParse(json['durationInMinutes'].toString()))
        : (json['duration'] != null 
            ? (json['duration'] is num ? (json['duration'] as num).toInt() : int.tryParse(json['duration'].toString()))
            : null);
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
