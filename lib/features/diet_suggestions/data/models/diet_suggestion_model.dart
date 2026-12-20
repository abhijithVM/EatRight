import 'package:eatright/features/diet_suggestions/domain/entities/meal_suggestion.dart';

class DietSuggestionModel extends MealSuggestion {
  const DietSuggestionModel({
    required super.mealType,
    required super.name,
    required super.ingredients,
    required super.reason,
    required super.imageUrl,
    required super.proteinPer100g,
    required super.fatPer100g,
  });

  factory DietSuggestionModel.fromJson(Map<String, dynamic> json) {
    final ingredientsJson = json['ingredients'];
    if (ingredientsJson is! List) {
      throw const FormatException('Meal ingredients must be a list.');
    }

    final protein = json['proteinPer100g'];
    final fat = json['fatPer100g'];
    if (protein is! num || fat is! num) {
      throw const FormatException('Meal nutrition values must be numbers.');
    }

    return DietSuggestionModel(
      mealType: _requiredString(json, 'mealType'),
      name: _requiredString(json, 'name'),
      ingredients: ingredientsJson.map((value) => value.toString()).toList(),
      reason: _requiredString(json, 'reason'),
      imageUrl: json['imageUrl'] as String? ?? '',
      proteinPer100g: protein.toDouble(),
      fatPer100g: fat.toDouble(),
    );
  }

  static String _requiredString(Map<String, dynamic> json, String key) {
    final value = json[key];
    if (value is! String || value.trim().isEmpty) {
      throw FormatException('Meal field "$key" must be a non-empty string.');
    }
    return value;
  }
}
