part of 'register_bloc.dart';

abstract class RegisterEvent extends Equatable {
  const RegisterEvent();

  @override
  List<Object> get props => [];
}

class RegisterSubmitted extends RegisterEvent {
  final String email;
  final String password;
  final String name;
  final String passwordConfirmation;
  const RegisterSubmitted(this.email, this.password, this.name, this.passwordConfirmation);

  @override
  List<Object> get props => [email, password, name, passwordConfirmation];
}
