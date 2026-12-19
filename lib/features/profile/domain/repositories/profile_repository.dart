import 'package:eatright/features/profile/domain/entities/user_profile.dart';

abstract class ProfileRepository {
  Future<UserProfile> saveUserProfile(UserProfile profile);

  Future<UserProfile> getUserProfile(String userId);
}
