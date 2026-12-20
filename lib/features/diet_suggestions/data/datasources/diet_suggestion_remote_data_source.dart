import 'dart:convert';

import 'package:eatright/features/diet_suggestions/data/models/diet_suggestion_model.dart';
import 'package:eatright/features/profile/domain/entities/user_profile.dart';
import 'package:langchain/langchain.dart';
import 'package:langchain_openai/langchain_openai.dart';

abstract class DietSuggestionRemoteDataSource {
  Future<List<DietSuggestionModel>> getSuggestions(UserProfile profile);
}

class DietSuggestionRemoteDataSourceImpl
    implements DietSuggestionRemoteDataSource {
  DietSuggestionRemoteDataSourceImpl({required this._apiKey});

  final String _apiKey;

  static const _responseSchema = {
    'type': 'object',
    'additionalProperties': false,
    'properties': {
      'meals': {
        'type': 'array',
        'items': {
          'type': 'object',
          'additionalProperties': false,
          'properties': {
            'mealType': {
              'type': 'string',
              'enum': ['breakfast', 'lunch', 'dinner', 'snack'],
            },
            'name': {'type': 'string'},
            'ingredients': {
              'type': 'array',
              'items': {'type': 'string'},
            },
            'reason': {'type': 'string'},
            'imageUrl': {'type': 'string'},
            'proteinPer100g': {'type': 'number'},
            'fatPer100g': {'type': 'number'},
          },
          'required': [
            'mealType',
            'name',
            'ingredients',
            'reason',
            'imageUrl',
            'proteinPer100g',
            'fatPer100g',
          ],
        },
      },
    },
    'required': ['meals'],
  };

  @override
  Future<List<DietSuggestionModel>> getSuggestions(UserProfile profile) async {
    if (_apiKey.trim().isEmpty) {
      throw StateError(
        'OpenAI API key is missing. Run with '
        '--dart-define=OPENAI_API_KEY=your_key.',
      );
    }

    final model = ChatOpenAI(
      apiKey: _apiKey,
      defaultOptions: ChatOpenAIOptions(
        model: ChatOpenAI.defaultModel,
        temperature: 0.4,
        responseFormat: ChatOpenAIResponseFormat.jsonSchema(
          const ChatOpenAIJsonSchema(
            name: 'diet_meal_suggestions',
            description: 'Meal ideas and approximate nutrition per 100 grams.',
            strict: true,
            schema: _responseSchema,
          ),
        ),
      ),
    );

    final prompt = ChatPromptTemplate.fromTemplates(const [
      (
        ChatMessageType.system,
        'You create general meal ideas for a fitness and diet-planning demo. '
            'Return meals as JSON matching the required schema. Provide 4 meals: '
            'breakfast, lunch, dinner, and one snack. Ingredients must be short '
            'strings. proteinPer100g and fatPer100g are approximate grams per '
            '100 grams of the prepared meal. Do not claim clinical accuracy or '
            'give medical treatment advice. imageUrl must be a public image URL '
            'only when you can provide one confidently; otherwise use an empty string.',
      ),
      (
        ChatMessageType.human,
        'Create meal suggestions for this profile:\n{profileJson}',
      ),
    ]);

    final result = await prompt.pipe(model).invoke({
      'profileJson': jsonEncode({
        'age': profile.age,
        'gender': profile.gender.name,
        'weightKg': profile.weightKg,
        'heightCm': profile.heightCm,
        'fitnessGoal': profile.fitnessGoal.name,
      }),
    });

    final decoded = jsonDecode(result.output.contentAsString);
    if (decoded is! Map<String, dynamic> || decoded['meals'] is! List) {
      throw const FormatException('The AI response has no meals list.');
    }

    return (decoded['meals'] as List)
        .map((meal) {
          if (meal is! Map<String, dynamic>) {
            throw const FormatException('Each meal must be a JSON object.');
          }
          return DietSuggestionModel.fromJson(meal);
        })
        .toList(growable: false);
  }
}
