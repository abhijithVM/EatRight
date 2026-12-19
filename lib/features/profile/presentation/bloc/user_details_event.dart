part of 'user_details_bloc.dart';

@immutable
sealed class UserDetailsEvent {
  const UserDetailsEvent();
}

final class SaveUserDetails extends UserDetailsEvent {
  const SaveUserDetails(this.userDetails);

  final UserProfile userDetails;
}

final class LoadUserDetails extends UserDetailsEvent {
  const LoadUserDetails(this.userId);

  final int userId;
}
