part of 'verify_otp_bloc.dart';

abstract class VerifyOTPEvent extends Equatable {
  const VerifyOTPEvent();

  @override
  List<Object> get props => [];
}

class VerifyOTPSubmitted extends VerifyOTPEvent {
  final String email;
  final String otp;

  const VerifyOTPSubmitted(this.email, this.otp);

  @override
  List<Object> get props => [email, otp];
}
