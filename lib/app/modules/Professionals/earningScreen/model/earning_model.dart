class EarningModel {
  final bool? success;
  final String? message;
  final Data? data;

  EarningModel({this.success, this.message, this.data});

  factory EarningModel.fromJson(Map<String, dynamic> json) {
    return EarningModel(
      success: json['success'] as bool?,
      message: json['message'] as String?,
      data: json['data'] != null ? Data.fromJson(json['data']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {'success': success, 'message': message, 'data': data?.toJson()};
  }
}

class Data {
  final Summary? summary;
  final List<RecentEarnings>? recentEarnings;

  Data({this.summary, this.recentEarnings});

  factory Data.fromJson(Map<String, dynamic> json) {
    return Data(
      summary: json['summary'] != null
          ? Summary.fromJson(json['summary'])
          : null,
      recentEarnings: (json['recentEarnings'] as List?)
          ?.map((e) => RecentEarnings.fromJson(e))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'summary': summary?.toJson(),
      'recentEarnings': recentEarnings?.map((e) => e.toJson()).toList(),
    };
  }
}

class Summary {
  final String? currency;
  final num? availableBalance;
  final num? pendingBalance;
  final num? thisMonthEarning;
  final num? lastMonthEarning;
  final num? platformFees;
  final num? netAmount;
  final num? avgTransaction;

  Summary({
    this.currency,
    this.availableBalance,
    this.pendingBalance,
    this.thisMonthEarning,
    this.lastMonthEarning,
    this.platformFees,
    this.netAmount,
    this.avgTransaction,
  });

  factory Summary.fromJson(Map<String, dynamic> json) {
    return Summary(
      currency: json['currency'] as String?,
      availableBalance: json['availableBalance'],
      pendingBalance: json['pendingBalance'],
      thisMonthEarning: json['thisMonthEarning'],
      lastMonthEarning: json['lastMonthEarning'],
      platformFees: json['platformFees'],
      netAmount: json['netAmount'],
      avgTransaction: json['avgTransaction'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'currency': currency,
      'availableBalance': availableBalance,
      'pendingBalance': pendingBalance,
      'thisMonthEarning': thisMonthEarning,
      'lastMonthEarning': lastMonthEarning,
      'platformFees': platformFees,
      'netAmount': netAmount,
      'avgTransaction': avgTransaction,
    };
  }
}

class RecentEarnings {
  final String? bookingId;
  final Client? client;
  final List<String>? services;
  final String? completedAt;
  final String? currency;
  final num? totalAmount;
  final num? paidAmount;

  RecentEarnings({
    this.bookingId,
    this.client,
    this.services,
    this.completedAt,
    this.currency,
    this.totalAmount,
    this.paidAmount,
  });

  factory RecentEarnings.fromJson(Map<String, dynamic> json) {
    return RecentEarnings(
      bookingId: json['bookingId'] as String?,
      client: json['client'] != null ? Client.fromJson(json['client']) : null,
      services: (json['services'] as List?)?.map((e) => e.toString()).toList(),
      completedAt: json['completedAt'] as String?,
      currency: json['currency'] as String?,
      totalAmount: json['totalamount'] ?? json['totalAmount'],
      paidAmount: json['paidAmount'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'bookingId': bookingId,
      'client': client?.toJson(),
      'services': services,
      'completedAt': completedAt,
      'currency': currency,
      'totalamount': totalAmount,
      'paidAmount': paidAmount,
    };
  }
}

class Client {
  final String? id;
  final String? name;
  final String? profileImage;

  Client({this.id, this.name, this.profileImage});

  factory Client.fromJson(Map<String, dynamic> json) {
    return Client(
      id: json['id'] as String?,
      name: json['name'] as String?,
      profileImage: json['profileImage'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'name': name, 'profileImage': profileImage};
  }
}

