import 'package:firebase_auth/firebase_auth.dart';
import 'package:news_app/features/auth/models/user_model.dart';

abstract class AuthServices {
  Future<UserModel> loginUsingEmail(String password, String email);
  Future<UserModel> signUpUsingEmail(
    String password,
    String email,
    String name,
  );
  Future<void> logout();
  User? checkUser();
}

class AuthServicesImpl extends AuthServices {
  final firebase = FirebaseAuth.instance;
  @override
  User? checkUser() {
    return firebase.currentUser;
  }

  @override
  Future<UserModel> loginUsingEmail(String password, String email) async {
    final userCredential = await firebase.signInWithEmailAndPassword(
      password: password,
      email: email,
    );
    final user = userCredential.user;

    if (user == null) {
      throw Exception('email or password is wrong , try again');
    }

    return UserModel.fromFirebase(user);
  }

  @override
  Future<void> logout() async {
    return await firebase.signOut();
  }

  @override
  Future<UserModel> signUpUsingEmail(
    String password,
    String email,
    String name,
  ) async {
    final userCredential = await firebase.createUserWithEmailAndPassword(
      password: password,
      email: email,
    );

    final user = userCredential.user;

    if (user == null) {
      throw Exception('Sign up faild - please try again');
    }
    // NOW set the name, as a separate call
    await user.updateDisplayName(name);
    await user.reload(); // refresh local copy to pick up the new name

    final updatedUser = firebase.currentUser!;

    return UserModel.fromFirebase(updatedUser);
  }
}
