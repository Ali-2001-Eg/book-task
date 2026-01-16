import '../../../../core/http/either.dart';
import '../../../../core/http/failure.dart';
import '../../../../core/http/http.dart';
import '../../../../core/helpers/helpers.dart';
import '../models/user_list_model.dart';

abstract interface class UsersDataSource {
  Future<Either<Failure, List<UserListItem>>> getAllUsers();
  Future<Either<Failure, void>> banUser(int userId);
  Future<Either<Failure, void>> deleteUser(int userId);
}

class UsersDataSourceImpl implements UsersDataSource {
  final GenericDataSource _genericDataSource;

  UsersDataSourceImpl(this._genericDataSource);

  @override
  Future<Either<Failure, List<UserListItem>>> getAllUsers() async {
    return await _genericDataSource.fetchData<UserListItem>(
      endpoint: Endpoints.users,
      fromJson: UserListItem.fromJson,
    );
  }

  @override
  Future<Either<Failure, void>> banUser(int userId) async {
    final result = await _genericDataSource.postData(
      endpoint: '${Endpoints.users}/$userId/ban',
    );
    return result.fold(
      (failure) => Left(failure),
      (_) => const Right(null),
    );
  }

  @override
  Future<Either<Failure, void>> deleteUser(int userId) async {
    final result = await _genericDataSource.deleteData(
      endpoint: '${Endpoints.users}/$userId',
    );
    return result.fold(
      (failure) => Left(failure),
      (_) => const Right(null),
    );
  }
}
