import 'package:bloc/bloc.dart';
import 'package:eatright/features/diet_suggestions/domain/entities/meal_suggestion.dart';
import 'package:eatright/features/diet_suggestions/domain/usecases/get_diet_suggestions.dart';
import 'package:eatright/features/profile/domain/entities/user_profile.dart';
import 'package:meta/meta.dart';

part 'diet_suggestion_event.dart';
part 'diet_suggestion_state.dart';

class DietSuggestionBloc
    extends Bloc<DietSuggestionEvent, DietSuggestionState> {
  DietSuggestionBloc(this.getDietSuggestions)
    : super(const DietSuggestionInitial()) {
    on<GenerateDietSuggestions>(_generateSuggestions);
  }

  final GetDietSuggestions getDietSuggestions;

  Future<void> _generateSuggestions(
    GenerateDietSuggestions event,
    Emitter<DietSuggestionState> emit,
  ) async {
    emit(const DietSuggestionLoading());

    try {
      final meals = await getDietSuggestions(event.profile);
      emit(DietSuggestionLoaded(meals));
    } catch (error) {
      emit(DietSuggestionError(error.toString()));
    }
  }
}
