part of 'users_bloc.dart';

abstract class UsersEvent extends Equatable {
  const UsersEvent();

  @override
  List<Object> get props => [];
}

class FetchAllUsers extends UsersEvent {
  const FetchAllUsers();
}

class BanUser extends UsersEvent {
  final int userId;
  const BanUser(this.userId);

  @override
  List<Object> get props => [userId];
}

class DeleteUser extends UsersEvent {
  final int userId;
  const DeleteUser(this.userId);

  @override
  List<Object> get props => [userId];
}
