/// Profile information collected by the onboarding screen.
///
/// This domain entity is independent of Flutter widgets and state management.
class UserProfile {
  const UserProfile({
    required this.name,
    required this.heightCm,
    required this.weightKg,
    required this.goal,
  });

  final String name;
  final double heightCm;
  final double weightKg;
  final String goal;
}
