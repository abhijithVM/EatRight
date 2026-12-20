import 'package:eatright/features/diet_suggestions/data/datasources/diet_suggestion_remote_data_source.dart';
import 'package:eatright/features/diet_suggestions/data/repositories/diet_suggestion_repository_impl.dart';
import 'package:eatright/features/diet_suggestions/domain/usecases/get_diet_suggestions.dart';
import 'package:eatright/features/diet_suggestions/presentation/bloc/diet_suggestion_bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import 'app.dart';

export 'app.dart' show MyApp;

void main() {
  const apiKey = String.fromEnvironment('OPENAI_API_KEY');
  final remoteDataSource = DietSuggestionRemoteDataSourceImpl(apiKey: apiKey);
  final repository = DietSuggestionRepositoryImpl(remoteDataSource);

  runApp(
    BlocProvider<DietSuggestionBloc>(
      create: (_) => DietSuggestionBloc(GetDietSuggestions(repository)),
      child: const MyApp(),
    ),
  );
}
