import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../data/data_sources/users_data_source.dart';
import '../../../data/models/user_list_model.dart';

part 'users_event.dart';
part 'users_state.dart';

class UsersBloc extends Bloc<UsersEvent, UsersState> {
  final UsersDataSource _usersDataSource;
  List<UserListItem> _currentUsers = [];

  UsersBloc(this._usersDataSource) : super(UsersInitial()) {
    on<FetchAllUsers>(_onFetchAllUsers);
    on<BanUser>(_onBanUser);
    on<DeleteUser>(_onDeleteUser);
  }

  Future<void> _onFetchAllUsers(
    FetchAllUsers event,
    Emitter<UsersState> emit,
  ) async {
    emit(UsersLoading());
    final result = await _usersDataSource.getAllUsers();
    result.fold(
      (failure) => emit(UsersError(failure.message)),
      (users) {
        _currentUsers = users;
        emit(UsersLoaded(users));
      },
    );
  }

  Future<void> _onBanUser(
    BanUser event,
    Emitter<UsersState> emit,
  ) async {
    emit(UsersLoaded(_currentUsers, isActionLoading: true));
    final result = await _usersDataSource.banUser(event.userId);
    result.fold(
      (failure) => emit(UsersLoaded(
        _currentUsers,
        actionMessage: failure.message,
        isActionError: true,
      )),
      (_) {
        emit(UsersLoaded(
          _currentUsers,
          actionMessage: 'User banned successfully',
        ));
        add(const FetchAllUsers());
      },
    );
  }

  Future<void> _onDeleteUser(
    DeleteUser event,
    Emitter<UsersState> emit,
  ) async {
    emit(UsersLoaded(_currentUsers, isActionLoading: true));
    final result = await _usersDataSource.deleteUser(event.userId);
    result.fold(
      (failure) => emit(UsersLoaded(
        _currentUsers,
        actionMessage: failure.message,
        isActionError: true,
      )),
      (_) {
        emit(UsersLoaded(
          _currentUsers,
          actionMessage: 'User deleted successfully',
        ));
        add(const FetchAllUsers());
      },
    );
  }
}
