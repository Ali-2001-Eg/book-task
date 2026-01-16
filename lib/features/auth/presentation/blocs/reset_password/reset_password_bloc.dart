import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../../../../core/http/failure.dart';
import '../../../data/data_sources/auth_data_source.dart';

part 'reset_password_event.dart';
part 'reset_password_state.dart';

class ResetPasswordBloc extends Bloc<ResetPasswordEvent, ResetPasswordState> {
  final AuthDataSource _authDataSource;

  ResetPasswordBloc(this._authDataSource) : super(ResetPasswordInitial()) {
    on<ResetPasswordSubmitted>(_onResetPasswordSubmitted);
  }

  Future<void> _onResetPasswordSubmitted(
    ResetPasswordSubmitted event,
    Emitter<ResetPasswordState> emit,
  ) async {
    emit(ResetPasswordLoading());
    final result = await _authDataSource.resetPassword(
      email: event.email,
      password: event.password,
      otp: event.otp,
    );
    result.fold(
      (failure) => emit(ResetPasswordFailure(failure)),
      (_) => emit(ResetPasswordSuccess()),
    );
  }
}
