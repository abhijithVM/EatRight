import 'package:eatright/core/theme/app_theme.dart';
import 'package:eatright/features/diet_suggestions/domain/entities/meal_suggestion.dart';
import 'package:material_ui/material_ui.dart';

class MealSuggestionCard extends StatelessWidget {
  const MealSuggestionCard({super.key, required this.meal});

  final MealSuggestion meal;

  @override
  Widget build(BuildContext context) => Card(
    margin: const EdgeInsets.only(bottom: 14),
    clipBehavior: Clip.antiAlias,
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (meal.imageUrl.isNotEmpty)
          Image.network(
            meal.imageUrl,
            height: 180,
            width: double.infinity,
            fit: BoxFit.cover,
            errorBuilder: (_, _, _) => _imageFallback(),
          )
        else
          _imageFallback(),
        Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                meal.mealType.toUpperCase(),
                style: TextStyle(
                  color: AppColors.forest,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 1,
                  fontSize: 12,
                ),
              ),
              const SizedBox(height: 6),
              Text(meal.name, style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: 8),
              Text(meal.ingredients.join(' · ')),
              const SizedBox(height: 8),
              Text(meal.reason),
              const SizedBox(height: 12),
              Text(
                'Per 100 g (approx.): '
                'Protein ${meal.proteinPer100g.toStringAsFixed(1)} g · '
                'Fat ${meal.fatPer100g.toStringAsFixed(1)} g',
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ],
          ),
        ),
      ],
    ),
  );

  Widget _imageFallback() => Container(
    height: 140,
    width: double.infinity,
    color: AppColors.cream,
    alignment: Alignment.center,
    child: const Icon(Icons.restaurant, size: 44, color: AppColors.forest),
  );
}
