import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../auth/data/models/user_model.dart';
import '../../../data/data_sources/profile_data_source.dart';

part 'profile_event.dart';
part 'profile_state.dart';

class ProfileBloc extends Bloc<ProfileEvent, ProfileState> {
  final ProfileDataSource _profileDataSource;

  ProfileBloc(this._profileDataSource) : super(ProfileInitial()) {
    on<FetchProfile>(_onFetchProfile);
  }

  Future<void> _onFetchProfile(
    FetchProfile event,
    Emitter<ProfileState> emit,
  ) async {
    emit(ProfileLoading());
    final result = await _profileDataSource.getProfile();
    result.fold(
      (failure) => emit(ProfileError(failure.message)),
      (userData) => emit(ProfileLoaded(userData)),
    );
  }
}
