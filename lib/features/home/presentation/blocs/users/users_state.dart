part of 'users_bloc.dart';

abstract class UsersState extends Equatable {
  const UsersState();

  @override
  List<Object> get props => [];
}

class UsersInitial extends UsersState {}

class UsersLoading extends UsersState {}

class UsersLoaded extends UsersState {
  final List<UserListItem> users;
  final bool isActionLoading;
  final String? actionMessage;
  final bool isActionError;

  const UsersLoaded(
    this.users, {
    this.isActionLoading = false,
    this.actionMessage,
    this.isActionError = false,
  });

  UsersLoaded copyWith({
    List<UserListItem>? users,
    bool? isActionLoading,
    String? actionMessage,
    bool? isActionError,
  }) {
    return UsersLoaded(
      users ?? this.users,
      isActionLoading: isActionLoading ?? this.isActionLoading,
      actionMessage: actionMessage,
      isActionError: isActionError ?? this.isActionError,
    );
  }

  @override
  List<Object> get props =>
      [users, isActionLoading, actionMessage ?? '', isActionError];
}

class UsersError extends UsersState {
  final String message;

  const UsersError(this.message);

  @override
  List<Object> get props => [message];
}
