import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:san_aa/core/failure/failure.dart';
import 'package:san_aa/features/profile/domain/entity/profile_entity.dart';
import 'package:san_aa/features/profile/domain/repo/profile_repository.dart';
import 'package:san_aa/features/profile/presentation/view_model/profile_cubit.dart';
import 'package:san_aa/features/profile/presentation/view_model/profile_state.dart';

class _FakeProfileRepository implements ProfileRepository {
  ProfileEntity current = const ProfileEntity(
    id: 'uid_1',
    fullName: 'Alaa',
    email: 'alaa@gmail.com',
    phone: '01000000000',
    address: 'Egypt',
  );

  @override
  Future<Either<Failure, ProfileEntity>> getProfile() async => Right(current);

  @override
  Future<Either<Failure, void>> logout() async => const Right(null);

  @override
  Future<Either<Failure, ProfileEntity>> updateProfile({
    required String fullName,
    required String phone,
    required String address,
  }) async {
    current = current.copyWith(
      fullName: fullName,
      phone: phone,
      address: address,
    );
    return Right(current);
  }
}

void main() {
  test('ProfileCubit loads, updates profile, and logs out', () async {
    final cubit = ProfileCubit(_FakeProfileRepository());
    await cubit.loadProfile();

    expect(cubit.state, isA<ProfileLoaded>());
    expect((cubit.state as ProfileLoaded).profile.fullName, 'Alaa');

    final states = <ProfileState>[];
    final sub = cubit.stream.listen(states.add);

    await cubit.updateProfile(
      fullName: 'Alaa Khaled',
      phone: '01111111111',
      address: 'Cairo',
    );
    await Future<void>.delayed(Duration.zero);
    await sub.cancel();

    expect(states.any((s) => s is ProfileUpdated), true);
    expect((cubit.state as ProfileLoaded).profile.fullName, 'Alaa Khaled');
    expect((cubit.state as ProfileLoaded).profile.role, 'customer');

    await cubit.logout();
    expect(cubit.state, isA<ProfileLoggedOut>());
    await cubit.close();
  });
}
