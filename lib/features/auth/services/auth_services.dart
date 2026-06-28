import 'dart:io';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:news_app/features/auth/models/user_model.dart';

abstract class AuthServices {
  Future<UserModel> loginUsingEmail(String password, String email);
  Future<UserModel> signUpUsingEmail(
    String password,
    String email,
    String name,
    File? photo, // ← new optional parameter
  );
  Future<void> logout();
  User? checkUser();
  Future<String?> uploadProfileImage(String uid, File imageFile);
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
    File? photo,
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

    // upload photo if provided
    if (photo != null) {
      final photoUrl = await uploadProfileImage(user.uid, photo);
      if (photoUrl != null) {
        await user.updatePhotoURL(photoUrl); // ✅ saves URL to Firebase Auth
      }
    }
    await user.reload(); // refresh local copy to pick up the new name

    final updatedUser = firebase.currentUser!;
    print('PHOTO URL: ${updatedUser.photoURL}'); // what does this print?

    return UserModel.fromFirebase(updatedUser);
  }

  @override
  Future<String?> uploadProfileImage(String uid, File imageFile) async {
    try {
      final ref = FirebaseStorage.instance
          .ref()
          .child('profile_photos')
          .child('$uid.jpg');

      await ref.putFile(imageFile);
      return await ref.getDownloadURL(); // returns URL string
    } catch (e) {
      print('UPLOAD ERROR: $e');

      return null; // upload failed — don't block signup
    }
  }
}
