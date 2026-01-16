part of '../service_locator.dart';
class HiveServiceLocator {
  static Future<void> execute({required GetIt getIt}) async {
    getIt.registerLazySingleton<HiveServiceImpl>(() => HiveServiceImpl.instance);
    getIt.registerLazySingleton<IUserCache>(() => HiveServiceImpl.instance);
    getIt.registerLazySingleton<ITokenCache>(() => HiveServiceImpl.instance);
    getIt.registerLazySingleton<ILocationCache>(() =>HiveServiceImpl.instance );

  }
}