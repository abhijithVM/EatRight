import 'package:dio/dio.dart';
import 'package:eatright/features/profile/data/datasources/profile_remote_data_source.dart';
import 'package:eatright/features/profile/data/repositories/profile_repository_impl.dart';
import 'package:eatright/features/profile/domain/usecases/get_user_profile.dart';
import 'package:eatright/features/profile/domain/usecases/save_user_profile.dart';
import 'package:eatright/features/profile/presentation/bloc/user_details_bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import 'app.dart';

export 'app.dart' show MyApp;

void main() {
  final profileRepository = ProfileRepositoryImpl(
    ProfileRemoteDataSourceImpl(Dio()),
  );

  runApp(
    BlocProvider<UserDetailsBloc>(
      create: (_) => UserDetailsBloc(
        saveUserProfile: SaveUserProfile(profileRepository),
        getUserProfile: GetUserProfile(profileRepository),
      ),
      child: const MyApp(),
    ),
  );
}
