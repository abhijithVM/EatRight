import 'package:eatright/features/diet_suggestions/domain/entities/meal_suggestion.dart';
import 'package:eatright/features/diet_suggestions/domain/repositories/diet_suggestion_repository.dart';
import 'package:eatright/features/profile/domain/entities/user_profile.dart';

class GetDietSuggestions {
  const GetDietSuggestions(this.repository);

  final DietSuggestionRepository repository;

  Future<List<MealSuggestion>> call(UserProfile profile) {
    return repository.getSuggestions(profile);
  }
}
