import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../../data/data_sources/auth_data_source.dart';
import 'package:book_task/core/http/failure.dart';

part 'forgot_password_event.dart';
part 'forgot_password_state.dart';

class ForgotPasswordBloc
    extends Bloc<ForgotPasswordEvent, ForgotPasswordState> {
  final AuthDataSource _authDataSource;

  ForgotPasswordBloc(this._authDataSource) : super(ForgotPasswordInitial()) {
    on<ForgotPasswordSubmitted>(_onForgotPasswordSubmitted);
  }

  Future<void> _onForgotPasswordSubmitted(
    ForgotPasswordSubmitted event,
    Emitter<ForgotPasswordState> emit,
  ) async {
    emit(ForgotPasswordLoading());
    final result = await _authDataSource.forgotPassword(email: event.email);
    result.fold(
      (failure) => emit(ForgotPasswordFailure(failure)),
      (_) => emit(ForgotPasswordSuccess()),
    );
  }
}
