import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import 'package:san_aa/features/auth/domain/usecase/login_use_case.dart';
import 'package:san_aa/features/auth/domain/usecase/logout_use_case.dart';
import 'package:san_aa/features/auth/domain/usecase/register_use_case.dart';
import 'package:san_aa/features/auth/domain/usecase/reset_password_use_case.dart';

import 'package:san_aa/features/auth/peresentation/view_model/auth_states.dart';

@injectable
class AuthCubit extends Cubit<AuthState> {
  final LoginUseCase loginUseCase;
  final RegisterUseCase registerUseCase;
  final ResetPasswordUseCase resetPasswordUseCase;
  final LogoutUseCase logoutUseCase;

  AuthCubit(
    this.loginUseCase,
    this.registerUseCase,
    this.resetPasswordUseCase,
    this.logoutUseCase,
  ) : super(AuthInitial());

  Future<void> login({required String email, required String password}) async {
    emit(AuthLoading());

    final result = await loginUseCase(email: email, password: password);

    result.fold(
      (failure) => emit(AuthError(failure.message)),
      (user) => emit(AuthSuccess(user)),
    );
  }

  Future<void> register({
    required String fullName,
    required String email,
    required String phone,
    required String password,
  }) async {
    if (state is AuthLoading) return;
    emit(AuthLoading());

    final result = await registerUseCase(
      fullName: fullName,
      email: email,
      phone: phone,
      password: password,
    );

    if (isClosed) return;

    result.fold(
      (failure) => emit(AuthError(failure.message)),
      (user) => emit(AuthRegisterSuccess(user)),
    );
  }

  Future<void> resetPassword({required String email}) async {
    emit(AuthLoading());

    final result = await resetPasswordUseCase(email: email);

    result.fold(
      (failure) => emit(AuthError(failure.message)),
      (_) => emit(AuthPasswordResetSent(email)),
    );
  }

  Future<void> logout() async {
    emit(AuthLoading());

    final result = await logoutUseCase();

    result.fold(
      (failure) => emit(AuthError(failure.message)),
      (_) => emit(AuthLoggedOut()),
    );
  }
}