import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../../data/data_sources/auth_data_source.dart';
import 'package:book_task/core/http/failure.dart';

part 'verify_otp_event.dart';
part 'verify_otp_state.dart';

class VerifyOTPBloc extends Bloc<VerifyOTPEvent, VerifyOTPState> {
  final AuthDataSource _authDataSource;

  VerifyOTPBloc(this._authDataSource) : super(VerifyOTPInitial()) {
    on<VerifyOTPSubmitted>(_onVerifyOTPSubmitted);
  }

  Future<void> _onVerifyOTPSubmitted(
    VerifyOTPSubmitted event,
    Emitter<VerifyOTPState> emit,
  ) async {
    emit(VerifyOTPLoading());
    final result = await _authDataSource.verifyOtp(email: event.email, otp: event.otp);
    result.fold(
      (failure) => emit(VerifyOTPFailure(failure)),
      (_) => emit(VerifyOTPSuccess()),
    );
  }
}
