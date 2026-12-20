import 'package:eatright/features/profile/domain/entities/profile_enums.dart';
import 'package:eatright/features/profile/domain/entities/user_profile.dart';

class UserProfileModel extends UserProfile {
  const UserProfileModel({
    required super.name,
    required super.age,
    required super.gender,
    required super.weightKg,
    required super.heightCm,
    required super.fitnessGoal,
    super.id,
    super.targetWeight,
  });

  factory UserProfileModel.fromJson(Map<String, dynamic> json) {
    return UserProfileModel(
      id: (json['id'] as num?)?.toInt(),
      name: json['name'] as String,
      age: (json['age'] as num).toInt(),
      heightCm: (json['height'] as num).toDouble(),
      weightKg: (json['weight'] as num).toDouble(),
      targetWeight: (json['targetWeight'] as num?)?.toDouble(),
      gender: _genderFromJson(json['gender']),
      fitnessGoal: _fitnessGoalFromJson(json['fitnessGoal']),
    );
  }

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{
      'name': name,
      'age': age,
      'height': heightCm,
      'weight': weightKg,
      'gender': gender.name,
      'fitnessGoal': fitnessGoal.name,
    };

    if (id != null) json['id'] = id;
    if (targetWeight != null) json['targetWeight'] = targetWeight;

    return json;
  }

  static Gender _genderFromJson(Object? value) {
    final normalized = value
        ?.toString()
        .replaceAll(RegExp(r'[_ ]'), '')
        .toLowerCase();
    return switch (normalized) {
      'female' => Gender.female,
      'male' => Gender.male,
      'other' => Gender.other,
      'prefernottosay' => Gender.preferNotToSay,
      _ => throw FormatException('Unknown gender value: $value'),
    };
  }

  static FitnessGoal _fitnessGoalFromJson(Object? value) {
    final normalized = value
        ?.toString()
        .replaceAll(RegExp(r'[_ ]'), '')
        .toLowerCase();
    return switch (normalized) {
      'weightloss' => FitnessGoal.weightLoss,
      'weightgain' => FitnessGoal.weightGain,
      _ => throw FormatException('Unknown fitness goal: $value'),
    };
  }
}
