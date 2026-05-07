class ServiceModel {
  final String id;
  final String title;
  final String? description;
  final int durationInMinutes;
  final double price;
  final String? profileImage;
  final String? category;

  ServiceModel({
    required this.id,
    required this.title,
    this.description,
    required this.durationInMinutes,
    required this.price,
    this.profileImage,
    this.category,
  });

  factory ServiceModel.fromJson(Map<String, dynamic> json) {
    return ServiceModel(
      id: json['id'] ?? json['_id'] ?? '',
      title: json['title'] ?? 'Unnamed Service',
      description: json['description'],
      durationInMinutes: (json['durationInMinutes'] ?? 0).toInt(),
      price: (json['price'] ?? 0).toDouble(),
      profileImage: json['profileImage'],
      category: json['category'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'durationInMinutes': durationInMinutes,
      'price': price,
      'profileImage': profileImage,
      'category': category,
    };
  }

  // Helper to format duration
  String getFormattedDuration() {
    if (durationInMinutes < 60) {
      return '$durationInMinutes min';
    } else {
      final hours = durationInMinutes ~/ 60;
      final minutes = durationInMinutes % 60;
      if (minutes == 0) {
        return '$hours hr';
      }
      return '$hours hr $minutes min';
    }
  }

  // Helper to format price
  String getFormattedPrice() {
    return '\$${price.toStringAsFixed(0)}';
  }
}
