import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:san_aa/core/failure/failure.dart';
import 'package:san_aa/features/auth/domain/entity/user_entity.dart';
import 'package:san_aa/features/auth/domain/repo/auth_repo.dart';

@lazySingleton
class RegisterUseCase {
  final AuthRepository repository;

  RegisterUseCase(this.repository);

  Future<Either<Failure, UserEntity>> call({
    required String fullName,
    required String email,
    required String phone,
    required String password,
  }) {
    return repository.register(
      fullName: fullName,
      email: email,
      phone: phone,
      password: password,
    );
  }
}