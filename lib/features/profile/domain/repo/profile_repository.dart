import 'package:dartz/dartz.dart';
import 'package:san_aa/core/failure/failure.dart';
import 'package:san_aa/features/profile/domain/entity/profile_entity.dart';

abstract class ProfileRepository {
  Future<Either<Failure, ProfileEntity>> getProfile();
  Future<Either<Failure, ProfileEntity>> updateProfile({
    required String fullName,
    required String phone,
    required String address,
  });
  Future<Either<Failure, void>> logout();
}
