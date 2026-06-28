import 'package:hive_flutter/hive_flutter.dart';
import 'package:news_app/features/auth/models/user_model.dart';

abstract class UserCacheService {
  void saveUser(UserModel user);
  UserModel? getUser();
  bool isLoggedIn();
  void clearUser();
}

class UserCacheHiveService extends UserCacheService {
  static Box get _box => Hive.box('user');
  static const String _userKey = 'current_user';
  static const String _loggedInKey = 'is_logged_in';
  @override
  void clearUser() {
    _box.delete(_userKey);
    _box.put(_loggedInKey, false);
  }

  @override
  UserModel? getUser() {
    final user = _box.get(_userKey);
    if (user == null) return null;
    final map = Map<String, dynamic>.from(user);
    return UserModel.fromMap(map, map['uid'] ?? '');
  }

  @override
  bool isLoggedIn() {
    return _box.get(_loggedInKey, defaultValue: false);
  }

  @override
  void saveUser(UserModel user) {
    _box.put(_userKey, user.toMap());
    _box.put(_loggedInKey, true);
  }
}
