part of '../service_locator.dart';
class AuthServiceLocator {
  static Future<void> execute({required GetIt getIt}) async {
    getIt.registerLazySingleton<AuthDataSource>(
        () => AuthDataSourceImpl(getIt<GenericDataSource>()));
    getIt.registerFactory<LoginBloc>(() => LoginBloc(getIt<AuthDataSource>()));
    getIt.registerFactory<RegisterBloc>(
        () => RegisterBloc(getIt<AuthDataSource>()));
    getIt.registerFactory<VerifyOTPBloc>(
        () => VerifyOTPBloc(getIt<AuthDataSource>()));
    getIt.registerFactory<ForgotPasswordBloc>(
        () => ForgotPasswordBloc(getIt<AuthDataSource>()));
    getIt.registerFactory<ResetPasswordBloc>(
        () => ResetPasswordBloc(getIt<AuthDataSource>()));
    
  }
}