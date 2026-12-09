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
    required String username,
    required String email,
   
    required String password,
  }) async {
    final credential = await firebaseAuth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );

    final user = credential.user;

    if (user == null) {
      throw Exception('User registration failed.');
    }

    await user.updateDisplayName(username);

    final userModel = UserModel(
      id: user.uid,
      name: username,
      email: email,
    );

    await firestore
        .collection('users')
        .doc(user.uid)
        .set(userModel.toJson());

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
      throw Exception('Login failed.');
    }

    final document = await firestore
        .collection('users')
        .doc(user.uid)
        .get();

    final userData = document.data();

    if (userData == null) {
      throw Exception('User data not found.');
    }

    return UserModel.fromJson(userData);
  }



 
}