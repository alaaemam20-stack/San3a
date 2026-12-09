import '../models/user_model.dart';

abstract class AuthRemoteDataSource {
  Future<UserModel> login({
    required String email,
    required String password,
  });

  Future<UserModel> register({
    required String fullName,
    required String email,
    required String phone,
    required String password,
  });

  Future<void> resetPassword({required String email});

  Future<void> logout();
}