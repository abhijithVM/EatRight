import 'package:dio/dio.dart';
import 'package:eatright/features/profile/data/models/user_profile_model.dart';

abstract class ProfileRemoteDataSource {
  Future<UserProfileModel> saveUserProfile(UserProfileModel profile);

  Future<UserProfileModel> getUserProfile(String userId);
}

class ProfileRemoteDataSourceImpl implements ProfileRemoteDataSource {
  ProfileRemoteDataSourceImpl(this.dio);

  final Dio dio;

  @override
  Future<UserProfileModel> saveUserProfile(UserProfileModel profile) async {
    final response = await dio.post<Map<String, dynamic>>(
      'https://dummyjson.com/users/add',
      data: profile.toJson(),
      options: Options(contentType: Headers.jsonContentType),
    );

    if (response.statusCode == 200 || response.statusCode == 201) {
      return UserProfileModel.fromJson(response.data!);
    }

    throw Exception('Failed to save profile');
  }

  @override
  Future<UserProfileModel> getUserProfile(String userId) async {
    final response = await dio.get<Map<String, dynamic>>(
      'https://dummyjson.com/users/$userId',
    );

    if (response.statusCode == 200) {
      return UserProfileModel.fromJson(response.data!);
    }

    throw Exception('Failed to get profile');
  }
}
