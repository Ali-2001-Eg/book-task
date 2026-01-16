import '../../../../core/http/either.dart';
import '../../../../core/http/failure.dart';
import '../../../../core/http/http.dart';
import '../../../../core/helpers/helpers.dart';
import '../../../auth/data/models/user_model.dart';

abstract interface class ProfileDataSource {
  Future<Either<Failure, UserData>> getProfile();
}

class ProfileDataSourceImpl implements ProfileDataSource {
  final GenericDataSource _genericDataSource;

  ProfileDataSourceImpl(this._genericDataSource);

  @override
  Future<Either<Failure, UserData>> getProfile() async {
    final result = await _genericDataSource.fetchResult<UserData>(
      endpoint: Endpoints.profile,
      fromJson: (json) {
        final userJson = json['user'] ?? json['data'] ?? json;
        return UserData.fromJson(userJson);
      },
    );
    return result;
  }
}
