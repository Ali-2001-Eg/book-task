part of 'local_storage.dart';

abstract interface class ILocationCache {
  Future<void> saveLastLocation({
    required double latitude,
    required double longitude,
    required double accuracy,
    required int timestamp,
  });

  Map<String, dynamic>? getLastLocation();

  Future<void> clearLastLocation();
}
