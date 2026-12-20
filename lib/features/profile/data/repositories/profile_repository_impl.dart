import 'package:eatright/features/profile/data/datasources/profile_remote_data_source.dart';
import 'package:eatright/features/profile/data/models/user_profile_model.dart';
import 'package:eatright/features/profile/domain/entities/user_profile.dart';
import 'package:eatright/features/profile/domain/repositories/profile_repository.dart';

class ProfileRepositoryImpl implements ProfileRepository {
  final ProfileRemoteDataSource remotedataSource;

  ProfileRepositoryImpl(this.remotedataSource);

  @override
  Future<UserProfile> saveUserProfile(UserProfile profile) async {
    final userProfileModel = UserProfileModel(
      id: profile.id,
      name: profile.name,
      age: profile.age,
      heightCm: profile.heightCm,
      weightKg: profile.weightKg,
      targetWeight: profile.targetWeight,
      gender: profile.gender,
      fitnessGoal: profile.fitnessGoal,
    );

    return await remotedataSource.saveUserProfile(userProfileModel);
  }

  @override
  Future<UserProfile> getUserProfile(String userId) async {
    return await remotedataSource.getUserProfile(userId);
  }
}
