import 'package:eatright/features/profile/domain/entities/user_profile.dart';
import 'package:eatright/features/profile/domain/repositories/profile_repository.dart';

class GetUserProfile {
  const GetUserProfile(this.repository);

  final ProfileRepository repository;

  Future<UserProfile> call(String userId) {
    return repository.getUserProfile(userId);
  }
}
