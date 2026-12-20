part of 'diet_suggestion_bloc.dart';

@immutable
sealed class DietSuggestionState {
  const DietSuggestionState();
}

final class DietSuggestionInitial extends DietSuggestionState {
  const DietSuggestionInitial();
}

final class DietSuggestionLoading extends DietSuggestionState {
  const DietSuggestionLoading();
}

final class DietSuggestionLoaded extends DietSuggestionState {
  const DietSuggestionLoaded(this.meals);

  final List<MealSuggestion> meals;
}

final class DietSuggestionError extends DietSuggestionState {
  const DietSuggestionError(this.message);

  final String message;
}
