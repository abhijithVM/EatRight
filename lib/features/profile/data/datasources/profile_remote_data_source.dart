import 'dart:convert';

import 'package:eatright/features/profile/data/models/user_profile_model.dart';
import 'package:http/http.dart' as http;


abstract class ProfileRemoteDataSource {
  Future<UserProfileModel> saveUserProfile(UserProfileModel profile);

  Future<UserProfileModel> getUserProfile(String userId);
}


class ProfileRemoteDataSourceImpl implements ProfileRemoteDataSource {
  final http.Client client;

  ProfileRemoteDataSourceImpl(this.client);

  @override
  Future<UserProfileModel> saveUserProfile(UserProfileModel profile) async {
    final response = await client.post(
      Uri.parse('https://dummyjson.com/users/add'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(profile.toJson()),
    );

    if (response.statusCode == 200 || response.statusCode == 201) {
      return UserProfileModel.fromJson(jsonDecode(response.body));
    }

    throw Exception('Failed to save profile');
  }

  @override
  Future<UserProfileModel> getUserProfile(String userId) async {
    final response = await client.get(
      Uri.parse('https://dummyjson.com/c/af09-0d72-42e9-9bde'),
    );

    if (response.statusCode == 200) {
      return UserProfileModel.fromJson(jsonDecode(response.body));
    }

    throw Exception('Failed to get profile');
  }
}
