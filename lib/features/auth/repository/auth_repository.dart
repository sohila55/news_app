import 'package:news_app/features/auth/models/user_model.dart';
import 'dart:io';

import 'package:firebase_auth/firebase_auth.dart';

abstract class AuthRepository {
  Future<UserModel> loginUsingEmail({
    required String email,
    required String password,
  });

  Future<UserModel> signUpUsingEmail({
    required String email,
    required String password,
    required String name,
    File? photo,
  });

  Future<void> logout();

  User? getCurrentFirebaseUser();

  UserModel? getCachedUser();

  bool isLoggedIn();
}
