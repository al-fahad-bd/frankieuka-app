class ReviewModel {
  String? id;
  String? professionalProfileId;
  String? clientId;
  int? rating;
  String? comment;
  String? createdAt;
  String? updatedAt;
  User? user;

  ReviewModel({
    this.id,
    this.professionalProfileId,
    this.clientId,
    this.rating,
    this.comment,
    this.createdAt,
    this.updatedAt,
    this.user,
  });

  ReviewModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    professionalProfileId = json['professionalProfileId'];
    clientId = json['clientId'];
    
    // Robustly handle rating as it might be int, double, or string
    if (json['rating'] != null) {
      if (json['rating'] is int) {
        rating = json['rating'];
      } else if (json['rating'] is double) {
        rating = (json['rating'] as double).toInt();
      } else if (json['rating'] is String) {
        rating = int.tryParse(json['rating']) ?? 
                 double.tryParse(json['rating'])?.toInt();
      }
    }
    
    comment = json['comment'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    user = json['user'] != null ? User.fromJson(json['user']) : null;
  }

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "professionalProfileId": professionalProfileId,
      "clientId": clientId,
      "rating": rating,
      "comment": comment,
      "createdAt": createdAt,
      "updatedAt": updatedAt,
      "user": user?.toJson(),
    };
  }
}

class User {
  String? id;
  String? name;
  String? profileImage;

  User({this.id, this.name, this.profileImage});

  User.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    profileImage = json['profileImage'];
  }

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "name": name,
      "profileImage": profileImage,
    };
  }
}
