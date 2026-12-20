part of 'diet_suggestion_bloc.dart';

@immutable
sealed class DietSuggestionEvent {
  const DietSuggestionEvent();
}

final class GenerateDietSuggestions extends DietSuggestionEvent {
  const GenerateDietSuggestions(this.profile);

  final UserProfile profile;
}
