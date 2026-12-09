import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import 'splash_state.dart';

@injectable
class SplashCubit extends Cubit<SplashState> {
  final FirebaseAuth firebaseAuth;

  SplashCubit(this.firebaseAuth) : super(SplashInitial());

  Future<void> checkUserSession() async {
    emit(SplashLoading());

    try {
      final user = await firebaseAuth.authStateChanges().first;
      if (isClosed) return;

      if (user != null) {
        emit(SplashAuthenticated());
      } else {
        emit(SplashUnauthenticated());
      }
    } catch (_) {
      if (!isClosed) {
        emit(SplashUnauthenticated());
      }
    }
  }
}
