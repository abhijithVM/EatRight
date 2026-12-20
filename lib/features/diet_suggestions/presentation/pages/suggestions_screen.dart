import 'package:eatright/features/diet_suggestions/domain/entities/meal_suggestion.dart';
import 'package:eatright/features/diet_suggestions/presentation/widgets/meal_suggestion_card.dart';
import 'package:material_ui/material_ui.dart';

class SuggestionsScreen extends StatelessWidget {
  const SuggestionsScreen({super.key, required this.meals});

  final List<MealSuggestion> meals;

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('AI meal suggestions')),
    body: meals.isEmpty
        ? const Center(child: Text('No meal suggestions were returned.'))
        : ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: meals.length,
            itemBuilder: (context, index) =>
                MealSuggestionCard(meal: meals[index]),
          ),
  );
}
