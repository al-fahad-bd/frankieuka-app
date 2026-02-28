class ProfessionalModel {
  final String id;
  final String userId;
  final String name;
  final List<String> specialization;
  final double rating;
  final int totalReviews;
  final String? profileImage;
  final String? bio;
  final int? experience;
  final String? gender;
  final List<String> workingDays;
  final String? startTime;
  final String? endTime;
  final bool isAvailable;
  final String verification;

  ProfessionalModel({
    required this.id,
    required this.userId,
    required this.name,
    required this.specialization,
    required this.rating,
    required this.totalReviews,
    this.profileImage,
    this.bio,
    this.experience,
    this.gender,
    required this.workingDays,
    this.startTime,
    this.endTime,
    required this.isAvailable,
    required this.verification,
  });

  factory ProfessionalModel.fromJson(Map<String, dynamic> json) {
    // Extract user data from nested user object
    final user = json['user'] as Map<String, dynamic>?;
    
    return ProfessionalModel(
      id: json['id'] ?? json['_id'] ?? '',
      userId: json['userId'] ?? '',
      name: user?['name'] ?? 'Unknown',
      specialization: json['specialization'] != null
          ? List<String>.from(json['specialization'])
          : [],
      rating: (json['rating'] ?? 0).toDouble(),
      totalReviews: json['totalReviews'] ?? 0,
      profileImage: user?['profileImage'],
      bio: json['bio'],
      experience: json['experience'],
      gender: user?['gender'],
      workingDays: json['workingDays'] != null
          ? List<String>.from(json['workingDays'])
          : [],
      startTime: json['startTime'],
      endTime: json['endTime'],
      isAvailable: json['isAvailable'] ?? true,
      verification: json['verification'] ?? 'PENDING',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'userId': userId,
      'name': name,
      'specialization': specialization,
      'rating': rating,
      'totalReviews': totalReviews,
      'profileImage': profileImage,
      'bio': bio,
      'experience': experience,
      'gender': gender,
      'workingDays': workingDays,
      'startTime': startTime,
      'endTime': endTime,
      'isAvailable': isAvailable,
      'verification': verification,
    };
  }

  // Helper method to get formatted specialization (first 2)
  String getFormattedSpecialization() {
    if (specialization.isEmpty) return 'No specialization';
    
    final formatted = specialization.take(2).map((spec) {
      // Convert BARBER to Barber, HAIRSTYLIST to Hairstylist
      return spec.split('_').map((word) {
        return word[0].toUpperCase() + word.substring(1).toLowerCase();
      }).join(' ');
    }).join(', ');
    
    return formatted;
  }

  // Helper to check if profile is complete
  bool get isProfileComplete {
    return name != 'Incomplete User' && 
           specialization.isNotEmpty &&
           profileImage != null;
  }
}
