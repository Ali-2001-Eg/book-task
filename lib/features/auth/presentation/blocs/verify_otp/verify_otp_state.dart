part of 'verify_otp_bloc.dart';

abstract class VerifyOTPState extends Equatable {
  const VerifyOTPState();

  @override
  List<Object?> get props => [];
}

class VerifyOTPInitial extends VerifyOTPState {}

class VerifyOTPLoading extends VerifyOTPState {}

class VerifyOTPSuccess extends VerifyOTPState {}

class VerifyOTPFailure extends VerifyOTPState {
  final Failure failure;

  const VerifyOTPFailure(this.failure);

  @override
  List<Object?> get props => [failure];
}
