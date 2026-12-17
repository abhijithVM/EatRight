part of 'user_details_bloc.dart';

@immutable
sealed class UserDetailsEvent {}

final class SaveUserDetails extends UserDetailsEvent {
  final UserProfile userDetails;

  SaveUserDetails(this.userDetails);
}


final class LoadUserDetails extends UserDetailsEvent {
  final int userId;

  LoadUserDetails(this.userId);
}