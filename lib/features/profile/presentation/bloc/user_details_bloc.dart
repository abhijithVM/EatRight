import 'package:bloc/bloc.dart';
import 'package:eatright/features/profile/domain/entities/user_profile.dart';
import 'package:eatright/features/profile/domain/usecases/get_user_profile.dart';
import 'package:eatright/features/profile/domain/usecases/save_user_profile.dart';
import 'package:meta/meta.dart';

part 'user_details_event.dart';
part 'user_details_state.dart';

class UserDetailsBloc extends Bloc<UserDetailsEvent, UserDetailsState> {
  UserDetailsBloc({required this.saveUserProfile, required this.getUserProfile})
    : super(UserDetailsInitial()) {
    on<SaveUserDetails>(_saveUserDetails);
    on<LoadUserDetails>(_loadUserDetails);
  }

  final SaveUserProfile saveUserProfile;
  final GetUserProfile getUserProfile;

  Future<void> _saveUserDetails(
    SaveUserDetails event,
    Emitter<UserDetailsState> emit,
  ) async {
    emit(UserDetailsLoading());

    try {
      final result = await saveUserProfile(event.userDetails);
      emit(UserDetailsLoaded(result));
    } catch (error) {
      emit(UserDetailsError(error.toString()));
    }
  }

  Future<void> _loadUserDetails(
    LoadUserDetails event,
    Emitter<UserDetailsState> emit,
  ) async {
    emit(UserDetailsLoading());

    try {
      final result = await getUserProfile(event.userId.toString());
      emit(UserDetailsLoaded(result));
    } catch (error) {
      emit(UserDetailsError(error.toString()));
    }
  }
}
