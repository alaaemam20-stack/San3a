import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:injectable/injectable.dart';
import 'package:san_aa/features/auth/data/data_source/auth_datasource.dart';

import '../models/user_model.dart';

@LazySingleton(as: AuthRemoteDataSource)
class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final FirebaseAuth firebaseAuth;
  final FirebaseFirestore firestore;

  AuthRemoteDataSourceImpl({
    required this.firebaseAuth,
    required this.firestore,
  });

  @override
  Future<UserModel> register({
    required String fullName,
    required String email,
    required String phone,
    required String password,
  }) async {
    final credential = await firebaseAuth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );

    final user = credential.user;

    if (user == null) {
      throw FirebaseAuthException(
        code: 'internal-error',
        message: 'User registration failed.',
      );
    }

    final userModel = UserModel(
      id: user.uid,
      fullName: fullName,
      email: email,
      phone: phone,
      photoUrl: user.photoURL,
      role: 'customer',
    );

    try {
      await user.updateDisplayName(fullName);

      await firestore
          .collection('users')
          .doc(user.uid)
          .set(userModel.toCreateJson(), SetOptions(merge: true));
    } catch (_) {
      try {
        await firebaseAuth.signOut();
      } catch (_) {}
      rethrow;
    }

    await firebaseAuth.signOut();

    // Sign out after registration so the user logs in explicitly.
    await firebaseAuth.signOut();

    return userModel;
  }

  @override
  Future<UserModel> login({
    required String email,
    required String password,
  }) async {
    final credential = await firebaseAuth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );

    final user = credential.user;

    if (user == null) {
      throw FirebaseAuthException(
        code: 'internal-error',
        message: 'Login failed.',
      );
    }

    final docRef = firestore.collection('users').doc(user.uid);
    final document = await docRef.get();
    final userData = document.data();

    // Recover safely from partial registration without creating a duplicate Auth account.
    if (!document.exists || userData == null) {
      final recoveredModel = UserModel.fromFirebaseUser(user);
      await docRef.set(recoveredModel.toCreateJson(), SetOptions(merge: true));
      return recoveredModel;
    }

    return UserModel.fromJson(userData, docId: user.uid);
  }

  @override
  Future<void> resetPassword({required String email}) async {
    await firebaseAuth.sendPasswordResetEmail(email: email);
  }

  @override
  Future<void> logout() async {
    await firebaseAuth.signOut();
  }
}
