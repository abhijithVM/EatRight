class MealSuggestion {
  const MealSuggestion({
    required this.mealType,
    required this.name,
    required this.ingredients,
    required this.reason,
    required this.imageUrl,
    required this.proteinPer100g,
    required this.fatPer100g,
  });

  final String mealType;
  final String name;
  final List<String> ingredients;
  final String reason;

  /// May be empty when the model cannot provide a usable image URL.
  final String imageUrl;

  /// Approximate grams of protein in a 100 g serving.
  final double proteinPer100g;

  /// Approximate grams of fat in a 100 g serving.
  final double fatPer100g;
}
