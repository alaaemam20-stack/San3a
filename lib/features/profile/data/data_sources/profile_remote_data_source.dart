import 'package:san_aa/features/profile/domain/entity/profile_entity.dart';

abstract class ProfileRemoteDataSource {
  Future<ProfileEntity> getProfile();
  Future<ProfileEntity> updateProfile({
    required String fullName,
    required String phone,
    required String address,
  });
  Future<void> logout();
}
