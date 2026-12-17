class UserProfile {
  const UserProfile({
    required this.name,
    required this.age,
    required this.gender,
    required this.weightKg,
    required this.heightCm,
    required this.targetWeight,
    required this.id,
  });

  final String name;
  final int age;
  final String gender;
  final double weightKg;
  final double heightCm;
  final int id;
  final double targetWeight;
}
