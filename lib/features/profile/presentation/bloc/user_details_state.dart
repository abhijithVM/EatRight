part of 'user_details_bloc.dart';

@immutable
sealed class UserDetailsState {}

final class UserDetailsInitial extends UserDetailsState {}

final class UserDetailsLoading extends UserDetailsState {}

final class UserDetailsLoaded extends UserDetailsState {
  final UserProfile userDetails;

  UserDetailsLoaded(this.userDetails);
}

final class UserDetailsError extends UserDetailsState {
  final String message;

  UserDetailsError(this.message);
}

final class UserDetailsEmpty extends UserDetailsState {}
