part of 'login_bloc.dart';

abstract class LoginEvent extends Equatable {
  const LoginEvent();

  @override
  List<Object> get props => [];
}

class LoginSubmitted extends LoginEvent {
  final String email;
  final String password;

  const LoginSubmitted(this.email, this.password);

  @override
  List<Object> get props => [email, password];
}

class SocialLoginSubmitted extends LoginEvent {
  final String accessToken;
  final String provider;

  const SocialLoginSubmitted({
    required this.accessToken,
    required this.provider,
  });

  @override
  List<Object> get props => [accessToken, provider];
}

class GoogleLoginSubmitted extends LoginEvent {
  const GoogleLoginSubmitted();
}
