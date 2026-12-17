import 'package:bloc/bloc.dart';
import 'package:eatright/features/profile/domain/entities/user_profile.dart';
import 'package:meta/meta.dart';

part 'user_details_event.dart';
part 'user_details_state.dart';

class UserDetailsBloc extends Bloc<UserDetailsEvent, UserDetailsState> {
  UserDetailsBloc() : super(UserDetailsInitial()) {
    on<SaveUserDetails>((event, emit) {
      emit(UserDetailsLoading(  ));
   
   

    });
    on<LoadUserDetails>((event, emit) {
      emit(UserDetailsLoading());
    
    });
  }
}
