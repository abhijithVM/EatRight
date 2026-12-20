part of 'user_details_bloc.dart';

@immutable
sealed class UserDetailsEvent {
  const UserDetailsEvent();
}

final class SaveUserDetailsEvent extends UserDetailsEvent {
  const SaveUserDetailsEvent(this.userDetails);

  final UserProfile userDetails;
}

final class GetUserDetailsEvent extends UserDetailsEvent {
  const GetUserDetailsEvent(this.userId);

  final int userId;
}
