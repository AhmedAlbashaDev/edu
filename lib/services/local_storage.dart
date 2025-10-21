import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

final localStorageProvider = Provider<LocalStorage>((ref) {
  return LocalStorage();
});

class LocalStorage {
  static FlutterSecureStorage? _prefs;

  static void _getInstance() => _prefs =  const FlutterSecureStorage();

  /// Returns [key] values from [_prefs]
  Future<String?> get(String key) async {
    _getInstance();
    return _prefs?.read(key: key);
  }

  /// Sets [value] to [key] key in [_prefs]
  Future<void> set(String key, dynamic value) async {
    _getInstance();
    await _prefs?.write(key: key, value: value);
  }

  /// Remove [key] value from [_prefs]
  Future<void> remove(String key) async {
    _getInstance();
    _prefs?.delete(key: key);
  }

  /// Clear all data in [_prefs]
  ///
  /// Uses when user logout form current session
  Future<void> clear() async {
    _getInstance();
    await _prefs?.deleteAll();
  }

  Future setToken(String token) async {
    _getInstance();
    await _prefs?.write(key: 'access_token', value: token);
  }

  Future<String?> getToken() async {
    _getInstance();
    return _prefs?.read(key: 'access_token');
  }

  Future setOnboardingSeen(String token) async {
    _getInstance();
    await _prefs?.write(key: 'onboarding_seen', value: 'true');
  }

  Future<bool> getOnboardingSeen() async {
    _getInstance();
    final value =  await _prefs?.read(key: 'onboarding_seen');
    return value == 'true' ? true : false;
  }
}
