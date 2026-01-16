import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../../data/data_sources/auth_data_source.dart';
import '../../../data/models/user_model.dart';
import 'package:book_task/core/http/failure.dart';

part 'login_event.dart';
part 'login_state.dart';

class LoginBloc extends Bloc<LoginEvent, LoginState> {
  final AuthDataSource _authDataSource;

  LoginBloc(this._authDataSource) : super(LoginInitial()) {
    on<LoginSubmitted>(_onLoginSubmitted);
    on<SocialLoginSubmitted>(_onSocialLoginSubmitted);
    on<GoogleLoginSubmitted>(_onGoogleLoginSubmitted);
  }

  Future<void> _onLoginSubmitted(
    LoginSubmitted event,
    Emitter<LoginState> emit,
  ) async {
    emit(LoginLoading());
    final result = await _authDataSource.login(
        email: event.email, password: event.password);
    result.fold(
      (failure) => emit(LoginFailure(failure)),
      (user) => emit(LoginSuccess(user)),
    );
  }

  Future<void> _onSocialLoginSubmitted(
    SocialLoginSubmitted event,
    Emitter<LoginState> emit,
  ) async {
    emit(LoginLoading());
    final result = await _authDataSource.socialLogin(
      accessToken: event.accessToken,
      provider: event.provider,
    );
    result.fold(
      (failure) => emit(LoginFailure(failure)),
      (user) => emit(LoginSuccess(user)),
    );
  }

  Future<void> _onGoogleLoginSubmitted(
    GoogleLoginSubmitted event,
    Emitter<LoginState> emit,
  ) async {
    emit(LoginLoading());
    final result = await _authDataSource.signInWithGoogle();
    result.fold(
      (failure) => emit(LoginFailure(failure)),
      (user) => emit(LoginSuccess(user)),
    );
  }
}
