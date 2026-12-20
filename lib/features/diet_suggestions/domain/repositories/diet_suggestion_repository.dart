import 'package:eatright/features/diet_suggestions/domain/entities/meal_suggestion.dart';
import 'package:eatright/features/profile/domain/entities/user_profile.dart';

abstract class DietSuggestionRepository {
  Future<List<MealSuggestion>> getSuggestions(UserProfile profile);
}
