import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:san_aa/core/failure/failure.dart';
import 'package:san_aa/features/auth/domain/entity/user_entity.dart';
import 'package:san_aa/features/auth/domain/repo/auth_repo.dart';

@lazySingleton
class LoginUseCase {
  final AuthRepository repository;

  LoginUseCase(this.repository);

  Future<Either<Failure, UserEntity>> call({
    required String email,
    required String password,
  }) {
    return repository.login(
      email: email,
      password: password,
    );
  }
}