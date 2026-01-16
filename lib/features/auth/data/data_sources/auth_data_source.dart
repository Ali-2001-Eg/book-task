import 'package:book_task/core/http/http.dart';
import 'package:book_task/core/local_storage/local_storage.dart';
import 'package:google_sign_in/google_sign_in.dart';

import '../../../../core/http/either.dart';
import '../../../../core/http/failure.dart';
import '../../../../core/helpers/helpers.dart';
import '../../../../core/service_locator/service_locator.dart';
import '../models/user_model.dart';

abstract interface class AuthDataSource {
  Future<Either<Failure, UserModel>> login({
    required String email,
    required String password,
  });

  Future<Either<Failure, UserModel>> register({
    required String name,
    required String email,
    required String password,
    required String passwordConfirmation,
  });

  Future<Either<Failure, Null>> verifyOtp({
    required String email,
    required String otp,
  });

  Future<Either<Failure, Null>> forgotPassword({
    required String email,
  });
  Future<Either<Failure, Null>> resetPassword({
    required String email,
    required String password,
    required String otp,
  });
  Future<Either<Failure, UserModel>> socialLogin({
    required String accessToken,
    required String provider,
  });

  Future<Either<Failure, UserModel>> signInWithGoogle();
}

class AuthDataSourceImpl implements AuthDataSource {
  final GenericDataSource _genericDataSource;

  AuthDataSourceImpl(this._genericDataSource);

  @override
  Future<Either<Failure, UserModel>> login({
    required String email,
    required String password,
  }) async {
    final result = await _genericDataSource.postData<UserModel>(
      endpoint: Endpoints.login,
      data: {
        'email': email,
        'password': password,
      },
      fromJson: UserModel.fromJson,
    );
    return result.fold(
      (failure) => Left(failure),
      (user) async {
        await getIt<ITokenCache>().saveAccessToken(user.token ?? "");
        await getIt<IUserCache>().cacheUserModel(user);
        
        return Right(user);
      },
    );
  }

  @override
  Future<Either<Failure, UserModel>> register({
    required String name,
    required String email,
    required String password,
    required String passwordConfirmation,
  }) {
    return _genericDataSource.postData<UserModel>(
      endpoint: Endpoints.register,
      data: {
        'name': name,
        'email': email,
        'password': password,
        'password_confirmation': passwordConfirmation,
      },
      fromJson: (json) => UserModel.fromJson(json),
    );
  }

  @override
  Future<Either<Failure, Null>> verifyOtp({
    required String email,
    required String otp,
  }) {
    return _genericDataSource.postData<Null>(
      endpoint: Endpoints.verifyOtp,
      data: {
        'email': email,
        'code': otp,
      },
    );
  }

  @override
  Future<Either<Failure, Null>> forgotPassword({
    required String email,
  }) {
    return _genericDataSource.postData<Null>(
      endpoint: Endpoints.forgotPassword,
      data: {
        'email': email,
      },
    );
  }

  @override
  Future<Either<Failure, UserModel>> socialLogin({
    required String accessToken,
    required String provider,
  }) async {
    final result = await _genericDataSource.postData<UserModel>(
      endpoint: Endpoints.socialLogin,
      data: {
        'access_token': accessToken,
        'provider': provider,
      },
      fromJson: (json) => UserModel.fromJson(json),
    );
    return result.fold(
      (failure) => Left(failure),
      (user) async {
        await getIt<ITokenCache>().saveAccessToken(user.token ?? "");
        await getIt<IUserCache>().cacheUserModel(user);
        return Right(user);
      },
    );
  }

  @override
  Future<Either<Failure, Null>> resetPassword({
    required String email,
    required String password,
    required String otp,
  }) {
    return _genericDataSource.postData<Null>(
      endpoint: Endpoints.resetPassword,
      data: {
        'email': email,
        'password': password,
        'otp': otp,
      },
    );
  }

  @override
  Future<Either<Failure, UserModel>> signInWithGoogle() async {
    try {
      final googleSignIn = GoogleSignIn.instance;

      // Initialize Google Sign-In (using default parameters)
      await googleSignIn.initialize(clientId: "1:653863154173:web:b90c6462a503955d01e994");

      final googleUser = await googleSignIn.authenticate();

      final googleAuth = await googleUser.authentication;
      final String? idToken = googleAuth.idToken;

      if (idToken == null) {
        return Left(UnknownFailure(message: 'Failed to get Google ID token'));
      }

      // Use idToken for social login as it's the standard for authentication
      return await socialLogin(accessToken: idToken, provider: 'google');
    } catch (e) {
      loggerError(e.toString());
      if (e is GoogleSignInException &&
          e.code == GoogleSignInExceptionCode.canceled) {
        return Left(UnknownFailure(message: 'Google Sign-In cancelled'));
      }
      return Left(UnknownFailure(message: e.toString()));
    }
  }
}
