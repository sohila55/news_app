import 'package:equatable/equatable.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/features/auth/models/user_model.dart';
import 'package:news_app/features/auth/services/auth_services.dart';
import 'package:news_app/features/auth/services/user_cache_service.dart';

part 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthCubit() : super(AuthInitial());

  final _authServices = AuthServicesImpl();
  final _cacheServices = UserCacheHiveService();

  //////////////// sign up ////////////////////////

  Future<void> signUp(String password, String email, String name) async {
    emit(AuthLoading());

    try {
      final user = await _authServices.signUpUsingEmail(password, email, name);
      _cacheServices.saveUser(user);
      if (!isClosed) {
        // ✅ safety check
        emit(AuthLoaded(user: user));
      }
    } catch (e) {
      if (!isClosed) {
        // ✅ safety check

        emit(AuthError(message: e.toString()));
      }
    }
  }

  /////////////// sign in //////////////////////////

  Future<void> login(String password, String email) async {
    emit(AuthLoading());

    try {
      final user = await _authServices.loginUsingEmail(password, email);
      _cacheServices.saveUser(user);
      emit(AuthLoaded(user: user));
    } on FirebaseAuthException catch (e) {
      emit(AuthError(message: e.toString()));
    } catch (e) {
      emit(AuthError(message: e.toString()));
    }
  }

  /////////////   check user //////////////////////

  void checkUser() async {
    /////// check from cache
    emit(AuthLoading());

    try {
      if (_cacheServices.isLoggedIn()) {
        final cachedUser = _cacheServices.getUser();

        if (cachedUser != null) {
          emit(AuthLoaded(user: cachedUser));
          return;
        }
      }

      final currentUser = _authServices.checkUser();
      if (currentUser != null) {
        final user = UserModel.fromFirebase(currentUser);
        _cacheServices.saveUser(user);
        emit(AuthLoaded(user: user));
        return;
      }
      emit(AuthLogOut());
    } on FirebaseAuthException catch (e) {
      emit(AuthError(message: e.toString()));
    } catch (e) {
      emit(AuthError(message: e.toString()));
    }
  }

  ////////////// delete user ///////////////////////

  Future<void> deleteUser() async {
    emit(AuthLoading());

    try {
      await _authServices.logout();
      _cacheServices.clearUser();
      emit(AuthLogOut());
    } catch (e) {
      emit(AuthError(message: e.toString()));
    }
  }
}
