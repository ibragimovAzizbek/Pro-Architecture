import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';

// @lazySingleton — bitta instance, hamma joyda shu
@lazySingleton
class LocalStorage {
  final SharedPreferences _prefs;

  LocalStorage(this._prefs);

  // ─── Token ────────────────────────────────────
  static const _tokenKey = 'auth_token';

  Future<void> saveToken(String token) =>
      _prefs.setString(_tokenKey, token);

  String? getToken() => _prefs.getString(_tokenKey);

  Future<void> clearToken() => _prefs.remove(_tokenKey);

  // ─── User ─────────────────────────────────────
  static const _userIdKey = 'user_id';

  Future<void> saveUserId(int id) =>
      _prefs.setInt(_userIdKey, id);

  int? getUserId() => _prefs.getInt(_userIdKey);

  // ─── Umumiy ───────────────────────────────────
  Future<void> clearAll() => _prefs.clear();
}

// SharedPreferences async bo'lgani uchun alohida module kerak
@module
abstract class StorageModule {
  // @preResolve — async bo'lgani uchun, configureDependencies() await qiladi
  @preResolve
  @lazySingleton
  Future<SharedPreferences> get prefs => SharedPreferences.getInstance();
}
