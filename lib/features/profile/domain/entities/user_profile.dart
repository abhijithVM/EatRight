import 'profile_enums.dart';

class UserProfile {
  const UserProfile({
    required this.name,
    required this.age,
    required this.gender,
    required this.weightKg,
    required this.heightCm,
    required this.fitnessGoal,
    this.id,
    this.targetWeight,
  });

  /// Null until the backend assigns an ID to a newly created profile.
  final int? id;
  final String name;
  final int age;
  final Gender gender;
  final double weightKg;
  final double heightCm;
  final FitnessGoal fitnessGoal;

  /// Optional desired weight in kilograms, separate from the goal category.
  final double? targetWeight;
}
