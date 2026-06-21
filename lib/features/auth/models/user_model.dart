import 'package:firebase_auth/firebase_auth.dart';

class UserModel {
  final String name;
  final String uid;
  final String email;
  final String createdAt;
  final String password;

  UserModel({
    required this.name,
    required this.uid,
    required this.email,
    required this.createdAt,
    required this.password,
  });

  // ── from Firebase Auth User (right after register/login) ──
  factory UserModel.fromFirebase(User firebaseUser) {
    return UserModel(
      uid: firebaseUser.uid,
      name: firebaseUser.displayName ?? 'User',
      email: firebaseUser.email ?? '',
      createdAt: DateTime.now().toIso8601String(),
      password: firebaseUser.uid,
    );
  }

  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      uid: map['uid'] ?? '',
      name: map['name'] ?? '',
      email: map['email'] ?? '',
      createdAt: map['createdAt'] ?? DateTime.now().toIso8601String(),
      password: map['password'] ?? '',
    );
  }

  // ── to Firestore document ──
  Map<String, dynamic> toMap() {
    return {
      'uid': uid,
      'name': name,
      'email': email,
      'createdAt': createdAt,
      'password': password,
    };
  }

  UserModel copyWith({String? name, String? image}) {
    return UserModel(
      uid: uid,
      name: name ?? this.name,
      email: email,
      createdAt: createdAt,
      password: password,
    );
  }
}
