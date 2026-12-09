// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:cloud_firestore/cloud_firestore.dart' as _i974;
import 'package:firebase_auth/firebase_auth.dart' as _i59;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:san_aa/core/di/firebase_module.dart' as _i527;
import 'package:san_aa/features/auth/data/data_source/auth_datasource.dart'
    as _i788;
import 'package:san_aa/features/auth/data/data_source/auth_datasource_imp.dart'
    as _i1061;
import 'package:san_aa/features/auth/data/repo/auth_repo_imp.dart' as _i651;
import 'package:san_aa/features/auth/domain/repo/auth_repo.dart' as _i628;
import 'package:san_aa/features/auth/domain/usecase/login_use_case.dart'
    as _i380;
import 'package:san_aa/features/auth/domain/usecase/register_use_case.dart'
    as _i242;
import 'package:san_aa/features/auth/peresentation/view_model/auth_cubit.dart'
    as _i926;
import 'package:san_aa/features/splash/peresentation/view_model/splash_cubit.dart'
    as _i1000;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final firebaseModule = _$FirebaseModule();
    gh.lazySingleton<_i59.FirebaseAuth>(() => firebaseModule.firebaseAuth);
    gh.lazySingleton<_i974.FirebaseFirestore>(() => firebaseModule.firestore);
    gh.lazySingleton<_i788.AuthRemoteDataSource>(
      () => _i1061.AuthRemoteDataSourceImpl(
        firebaseAuth: gh<_i59.FirebaseAuth>(),
        firestore: gh<_i974.FirebaseFirestore>(),
      ),
    );
    gh.factory<_i1000.SplashCubit>(
      () => _i1000.SplashCubit(gh<_i59.FirebaseAuth>()),
    );
    gh.lazySingleton<_i628.AuthRepository>(
      () => _i651.AuthRepositoryImpl(gh<_i788.AuthRemoteDataSource>()),
    );
    gh.lazySingleton<_i380.LoginUseCase>(
      () => _i380.LoginUseCase(gh<_i628.AuthRepository>()),
    );
    gh.lazySingleton<_i242.RegisterUseCase>(
      () => _i242.RegisterUseCase(gh<_i628.AuthRepository>()),
    );
    gh.factory<_i926.AuthCubit>(
      () => _i926.AuthCubit(
        gh<_i380.LoginUseCase>(),
        gh<_i242.RegisterUseCase>(),
      ),
    );
    return this;
  }
}

class _$FirebaseModule extends _i527.FirebaseModule {}
