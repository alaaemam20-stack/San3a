import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:san_aa/core/failure/failure.dart';
import 'package:san_aa/features/auth/domain/entity/user_entity.dart';
import 'package:san_aa/features/auth/domain/repo/auth_repo.dart';
import 'package:san_aa/features/auth/domain/usecase/login_use_case.dart';
import 'package:san_aa/features/auth/domain/usecase/logout_use_case.dart';
import 'package:san_aa/features/auth/domain/usecase/register_use_case.dart';
import 'package:san_aa/features/auth/domain/usecase/reset_password_use_case.dart';
import 'package:san_aa/features/auth/peresentation/view_model/auth_cubit.dart';
import 'package:san_aa/features/auth/peresentation/view_model/auth_states.dart';

class _FakeAuthRepository implements AuthRepository {
  bool shouldFail = false;
  String? capturedPhone;
  String? capturedFullName;

  static const _user = UserEntity(
    id: 'uid_1',
    fullName: 'Alaa',
    email: 'alaa@gmail.com',
    phone: '01012345678',
  );

  @override
  Future<Either<Failure, UserEntity>> login({
    required String email,
    required String password,
  }) async {
    if (shouldFail) {
      return const Left(Failure('Invalid email or password.'));
    }
    return const Right(_user);
  }

  @override
  Future<Either<Failure, UserEntity>> register({
    required String fullName,
    required String email,
    required String phone,
    required String password,
  }) async {
    capturedFullName = fullName;
    capturedPhone = phone;
    if (shouldFail) {
      return const Left(Failure('This email is already registered.'));
    }
    return const Right(_user);
  }

  @override
  Future<Either<Failure, void>> resetPassword({required String email}) async {
    if (shouldFail) {
      return const Left(Failure('Please enter a valid email address.'));
    }
    return const Right(null);
  }

  @override
  Future<Either<Failure, void>> logout() async {
    if (shouldFail) {
      return const Left(Failure('Logout failed.'));
    }
    return const Right(null);
  }
}

void main() {
  late _FakeAuthRepository fakeRepo;
  late AuthCubit cubit;

  setUp(() {
    fakeRepo = _FakeAuthRepository();
    cubit = AuthCubit(
      LoginUseCase(fakeRepo),
      RegisterUseCase(fakeRepo),
      ResetPasswordUseCase(fakeRepo),
      LogoutUseCase(fakeRepo),
    );
  });

  tearDown(() async {
    await cubit.close();
  });

  test('login emits AuthLoading then AuthSuccess on success', () async {
    final states = <AuthState>[];
    final sub = cubit.stream.listen(states.add);

    await cubit.login(email: 'alaa@gmail.com', password: 'password123');
    await Future<void>.delayed(Duration.zero);
    await sub.cancel();

    expect(states.length, 2);
    expect(states[0], isA<AuthLoading>());
    expect(states[1], isA<AuthSuccess>());
  });

  test('login emits AuthLoading then AuthError on failure', () async {
    fakeRepo.shouldFail = true;
    final states = <AuthState>[];
    final sub = cubit.stream.listen(states.add);

    await cubit.login(email: 'alaa@gmail.com', password: 'wrong');
    await Future<void>.delayed(Duration.zero);
    await sub.cancel();

    expect(states.length, 2);
    expect(states[0], isA<AuthLoading>());
    expect(states[1], isA<AuthError>());
    expect((states[1] as AuthError).message, 'Invalid email or password.');
  });

  test(
    'register forwards fullName and phone and emits AuthRegisterSuccess',
    () async {
      final states = <AuthState>[];
      final sub = cubit.stream.listen(states.add);

      await cubit.register(
        fullName: 'Alaa Khaled',
        email: 'alaa@gmail.com',
        phone: '01099999999',
        password: 'password123',
      );
      await Future<void>.delayed(Duration.zero);
      await sub.cancel();

      expect(fakeRepo.capturedFullName, 'Alaa Khaled');
      expect(fakeRepo.capturedPhone, '01099999999');
      expect(states.length, 2);
      expect(states[0], isA<AuthLoading>());
      expect(states[1], isA<AuthRegisterSuccess>());
    },
  );

  test('register emits AuthError on failure', () async {
    fakeRepo.shouldFail = true;
    final states = <AuthState>[];
    final sub = cubit.stream.listen(states.add);

    await cubit.register(
      fullName: 'Alaa Khaled',
      email: 'alaa@gmail.com',
      phone: '01099999999',
      password: 'password123',
    );
    await Future<void>.delayed(Duration.zero);
    await sub.cancel();

    expect(states.length, 2);
    expect(states[0], isA<AuthLoading>());
    expect(states[1], isA<AuthError>());
    expect((states[1] as AuthError).message, 'This email is already registered.');
  });

  test('resetPassword emits AuthPasswordResetSent on success', () async {
    final states = <AuthState>[];
    final sub = cubit.stream.listen(states.add);

    await cubit.resetPassword(email: 'alaa@gmail.com');
    await Future<void>.delayed(Duration.zero);
    await sub.cancel();

    expect(states.last, isA<AuthPasswordResetSent>());
  });

  test('logout emits AuthLoggedOut on success', () async {
    final states = <AuthState>[];
    final sub = cubit.stream.listen(states.add);

    await cubit.logout();
    await Future<void>.delayed(Duration.zero);
    await sub.cancel();

    expect(states.last, isA<AuthLoggedOut>());
  });
}
