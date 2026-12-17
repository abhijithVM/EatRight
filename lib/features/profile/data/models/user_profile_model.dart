import 'package:eatright/features/profile/domain/entities/user_profile.dart';

class UserProfileModel extends UserProfile {
  const UserProfileModel({
    required super.id,
    required super.name,
    required super.age,
    required super.heightCm,
    required super.weightKg,
    required super.targetWeight,
    required super.gender,
  });

  factory UserProfileModel.fromJson(Map<String, dynamic> json) {
    return UserProfileModel(
      id: json['id'],
      name: json['name'],
      age: json['age'],
      heightCm: (json['height'] as num).toDouble(),
      weightKg: (json['weight'] as num).toDouble(),
      targetWeight: (json['targetWeight'] as num).toDouble(),
      gender: json['gender'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'age': age,
      'height': heightCm,
      'weight': weightKg,
      'targetWeight': targetWeight,
      'gender': gender,
    };
  }
}
