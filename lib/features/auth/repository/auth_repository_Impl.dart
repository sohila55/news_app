import 'dart:io';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:news_app/features/auth/models/user_model.dart';
import 'package:news_app/features/auth/repository/auth_repository.dart';
import 'package:news_app/features/auth/services/auth_services.dart';
import 'package:news_app/features/auth/services/user_cache_service.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthServices _authService;
  final UserCacheService _cacheService;

  AuthRepositoryImpl({
    required AuthServices authService,
    required UserCacheService cacheService,
  }) : _authService = authService,
       _cacheService = cacheService;

  @override
  Future<UserModel> loginUsingEmail({
    required String email,
    required String password,
  }) async {
    final user = await _authService.loginUsingEmail(password, email);

    _cacheService.saveUser(user);

    return user;
  }

  @override
  Future<UserModel> signUpUsingEmail({
    required String email,
    required String password,
    required String name,
    File? photo,
  }) async {
    final user = await _authService.signUpUsingEmail(
      password,
      email,
      name,
      photo,
    );

    _cacheService.saveUser(user);

    return user;
  }

  @override
  Future<void> logout() async {
    await _authService.logout();

    _cacheService.clearUser();
  }

  @override
  User? getCurrentFirebaseUser() {
    return _authService.checkUser();
  }

  @override
  UserModel? getCachedUser() {
    return _cacheService.getUser();
  }

  @override
  bool isLoggedIn() {
    return _cacheService.isLoggedIn();
  }
}
