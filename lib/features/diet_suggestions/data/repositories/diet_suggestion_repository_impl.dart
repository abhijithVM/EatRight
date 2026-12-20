import 'package:eatright/features/diet_suggestions/data/datasources/diet_suggestion_remote_data_source.dart';
import 'package:eatright/features/diet_suggestions/domain/entities/meal_suggestion.dart';
import 'package:eatright/features/diet_suggestions/domain/repositories/diet_suggestion_repository.dart';
import 'package:eatright/features/profile/domain/entities/user_profile.dart';

class DietSuggestionRepositoryImpl implements DietSuggestionRepository {
  const DietSuggestionRepositoryImpl(this.remoteDataSource);

  final DietSuggestionRemoteDataSource remoteDataSource;

  @override
  Future<List<MealSuggestion>> getSuggestions(UserProfile profile) {
    return remoteDataSource.getSuggestions(profile);
  }
}
