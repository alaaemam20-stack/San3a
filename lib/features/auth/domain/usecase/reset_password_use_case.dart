import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:san_aa/core/failure/failure.dart';
import 'package:san_aa/features/auth/domain/repo/auth_repo.dart';

@lazySingleton
class ResetPasswordUseCase {
  final AuthRepository repository;

  ResetPasswordUseCase(this.repository);

  Future<Either<Failure, void>> call({required String email}) {
    return repository.resetPassword(email: email);
  }
}
