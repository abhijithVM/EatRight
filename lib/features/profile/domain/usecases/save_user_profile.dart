import 'package:eatright/features/profile/domain/entities/user_profile.dart';
import 'package:eatright/features/profile/domain/repositories/profile_repository.dart';

class SaveUserProfile {
  const SaveUserProfile(this.repository);

  final ProfileRepository repository;

  Future<UserProfile> call(UserProfile profile) {
    return repository.saveUserProfile(profile);
  }
}
