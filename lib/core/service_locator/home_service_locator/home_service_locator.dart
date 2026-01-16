part of '../service_locator.dart';

class HomeServiceLocator {
  static Future<void> execute({required GetIt getIt}) async {
    // Data Sources
    getIt.registerLazySingleton<UsersDataSource>(
      () => UsersDataSourceImpl(getIt<GenericDataSource>()),
    );
    getIt.registerLazySingleton<ProfileDataSource>(
      () => ProfileDataSourceImpl(getIt<GenericDataSource>()),
    );
    getIt.registerLazySingleton<ReportsDataSource>(
      () => ReportsDataSourceImpl(getIt<GenericDataSource>()),
    );

    // BLoCs
    getIt.registerFactory<UsersBloc>(
      () => UsersBloc(getIt<UsersDataSource>())..add(const FetchAllUsers()),
    );
    getIt.registerFactory<ProfileBloc>(
      () => ProfileBloc(getIt<ProfileDataSource>())..add(const FetchProfile()),
    );
    getIt.registerFactory<ReportsBloc>(
      () => ReportsBloc(getIt<ReportsDataSource>()),
    );
  }
}
