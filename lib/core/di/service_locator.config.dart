// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:cloud_firestore/cloud_firestore.dart' as _i974;
import 'package:dio/dio.dart' as _i361;
import 'package:firebase_auth/firebase_auth.dart' as _i59;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:san_aa/core/di/firebase_module.dart' as _i527;
import 'package:san_aa/core/di/network_module.dart' as _i922;
import 'package:san_aa/features/auth/data/data_source/auth_datasource.dart'
    as _i788;
import 'package:san_aa/features/auth/data/data_source/auth_datasource_imp.dart'
    as _i1061;
import 'package:san_aa/features/auth/data/repo/auth_repo_imp.dart' as _i651;
import 'package:san_aa/features/auth/domain/repo/auth_repo.dart' as _i628;
import 'package:san_aa/features/auth/domain/usecase/login_use_case.dart'
    as _i380;
import 'package:san_aa/features/auth/domain/usecase/logout_use_case.dart'
    as _i1064;
import 'package:san_aa/features/auth/domain/usecase/register_use_case.dart'
    as _i242;
import 'package:san_aa/features/auth/domain/usecase/reset_password_use_case.dart'
    as _i801;
import 'package:san_aa/features/auth/peresentation/view_model/auth_cubit.dart'
    as _i926;
import 'package:san_aa/features/booking/data/data_sources/booking_remote_data_source.dart'
    as _i276;
import 'package:san_aa/features/booking/data/data_sources/booking_remote_data_source_impl.dart'
    as _i1049;
import 'package:san_aa/features/booking/data/repo/booking_repository_impl.dart'
    as _i963;
import 'package:san_aa/features/booking/domain/repo/booking_repository.dart'
    as _i137;
import 'package:san_aa/features/booking/presentation/view_model/worker_profile_cubit.dart'
    as _i311;
import 'package:san_aa/features/home/data/data_sources/home_remote_data_source.dart'
    as _i1067;
import 'package:san_aa/features/home/data/data_sources/home_remote_data_source_impl.dart'
    as _i202;
import 'package:san_aa/features/home/data/repo/home_repository_impl.dart'
    as _i270;
import 'package:san_aa/features/home/domain/repo/home_repository.dart' as _i813;
import 'package:san_aa/features/home/presentation/view_model/home_cubit.dart'
    as _i771;
import 'package:san_aa/features/home/presentation/view_model/offers_cubit.dart'
    as _i916;
import 'package:san_aa/features/notifications/data/data_sources/notifications_remote_data_source.dart'
    as _i103;
import 'package:san_aa/features/notifications/data/data_sources/notifications_remote_data_source_impl.dart'
    as _i6;
import 'package:san_aa/features/notifications/data/repo/notifications_repository_impl.dart'
    as _i1008;
import 'package:san_aa/features/notifications/domain/repo/notifications_repository.dart'
    as _i496;
import 'package:san_aa/features/notifications/presentation/view_model/notifications_cubit.dart'
    as _i536;
import 'package:san_aa/features/orders/data/data_sources/orders_remote_data_source.dart'
    as _i290;
import 'package:san_aa/features/orders/data/data_sources/orders_remote_data_source_impl.dart'
    as _i790;
import 'package:san_aa/features/orders/data/repo/orders_repository_impl.dart'
    as _i421;
import 'package:san_aa/features/orders/domain/repo/orders_repository.dart'
    as _i374;
import 'package:san_aa/features/orders/presentation/view_model/orders_cubit.dart'
    as _i629;
import 'package:san_aa/features/profile/data/data_sources/profile_remote_data_source.dart'
    as _i782;
import 'package:san_aa/features/profile/data/data_sources/profile_remote_data_source_impl.dart'
    as _i937;
import 'package:san_aa/features/profile/data/repo/profile_repository_impl.dart'
    as _i521;
import 'package:san_aa/features/profile/domain/repo/profile_repository.dart'
    as _i197;
import 'package:san_aa/features/profile/presentation/view_model/profile_cubit.dart'
    as _i355;
import 'package:san_aa/features/services/data/data_sources/services_remote_data_source.dart'
    as _i171;
import 'package:san_aa/features/services/data/data_sources/services_remote_data_source_impl.dart'
    as _i323;
import 'package:san_aa/features/services/data/repo/services_repository_impl.dart'
    as _i448;
import 'package:san_aa/features/services/domain/repo/services_repository.dart'
    as _i409;
import 'package:san_aa/features/services/presentation/view_model/craftsmen_cubit.dart'
    as _i596;
import 'package:san_aa/features/services/presentation/view_model/service_details_cubit.dart'
    as _i430;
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
    final networkModule = _$NetworkModule();
    gh.lazySingleton<_i59.FirebaseAuth>(() => firebaseModule.firebaseAuth);
    gh.lazySingleton<_i974.FirebaseFirestore>(() => firebaseModule.firestore);
    gh.lazySingleton<_i361.Dio>(() => networkModule.dio);
    gh.lazySingleton<_i290.OrdersRemoteDataSource>(
      () => _i790.OrdersRemoteDataSourceImpl(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i782.ProfileRemoteDataSource>(
      () => _i937.ProfileRemoteDataSourceImpl(
        firebaseAuth: gh<_i59.FirebaseAuth>(),
        firestore: gh<_i974.FirebaseFirestore>(),
      ),
    );
    gh.lazySingleton<_i374.OrdersRepository>(
      () => _i421.OrdersRepositoryImpl(gh<_i290.OrdersRemoteDataSource>()),
    );
    gh.lazySingleton<_i171.ServicesRemoteDataSource>(
      () => _i323.ServicesRemoteDataSourceImpl(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i276.BookingRemoteDataSource>(
      () => _i1049.BookingRemoteDataSourceImpl(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i1067.HomeRemoteDataSource>(
      () => _i202.HomeRemoteDataSourceImpl(
        dio: gh<_i361.Dio>(),
        firebaseAuth: gh<_i59.FirebaseAuth>(),
        firestore: gh<_i974.FirebaseFirestore>(),
      ),
    );
    gh.lazySingleton<_i788.AuthRemoteDataSource>(
      () => _i1061.AuthRemoteDataSourceImpl(
        firebaseAuth: gh<_i59.FirebaseAuth>(),
        firestore: gh<_i974.FirebaseFirestore>(),
      ),
    );
    gh.lazySingleton<_i103.NotificationsRemoteDataSource>(
      () => _i6.NotificationsRemoteDataSourceImpl(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i813.HomeRepository>(
      () => _i270.HomeRepositoryImpl(gh<_i1067.HomeRemoteDataSource>()),
    );
    gh.lazySingleton<_i197.ProfileRepository>(
      () => _i521.ProfileRepositoryImpl(gh<_i782.ProfileRemoteDataSource>()),
    );
    gh.factory<_i1000.SplashCubit>(
      () => _i1000.SplashCubit(gh<_i59.FirebaseAuth>()),
    );
    gh.lazySingleton<_i628.AuthRepository>(
      () => _i651.AuthRepositoryImpl(gh<_i788.AuthRemoteDataSource>()),
    );
    gh.factory<_i771.HomeCubit>(
      () => _i771.HomeCubit(gh<_i813.HomeRepository>()),
    );
    gh.lazySingleton<_i496.NotificationsRepository>(
      () => _i1008.NotificationsRepositoryImpl(
        gh<_i103.NotificationsRemoteDataSource>(),
      ),
    );
    gh.factory<_i536.NotificationsCubit>(
      () => _i536.NotificationsCubit(gh<_i496.NotificationsRepository>()),
    );
    gh.factory<_i355.ProfileCubit>(
      () => _i355.ProfileCubit(gh<_i197.ProfileRepository>()),
    );
    gh.factory<_i916.OffersCubit>(
      () => _i916.OffersCubit(gh<_i1067.HomeRemoteDataSource>()),
    );
    gh.factory<_i629.OrdersCubit>(
      () => _i629.OrdersCubit(gh<_i374.OrdersRepository>()),
    );
    gh.lazySingleton<_i137.BookingRepository>(
      () => _i963.BookingRepositoryImpl(gh<_i276.BookingRemoteDataSource>()),
    );
    gh.lazySingleton<_i409.ServicesRepository>(
      () => _i448.ServicesRepositoryImpl(gh<_i171.ServicesRemoteDataSource>()),
    );
    gh.lazySingleton<_i380.LoginUseCase>(
      () => _i380.LoginUseCase(gh<_i628.AuthRepository>()),
    );
    gh.lazySingleton<_i1064.LogoutUseCase>(
      () => _i1064.LogoutUseCase(gh<_i628.AuthRepository>()),
    );
    gh.lazySingleton<_i242.RegisterUseCase>(
      () => _i242.RegisterUseCase(gh<_i628.AuthRepository>()),
    );
    gh.lazySingleton<_i801.ResetPasswordUseCase>(
      () => _i801.ResetPasswordUseCase(gh<_i628.AuthRepository>()),
    );
    gh.factory<_i926.AuthCubit>(
      () => _i926.AuthCubit(
        gh<_i380.LoginUseCase>(),
        gh<_i242.RegisterUseCase>(),
        gh<_i801.ResetPasswordUseCase>(),
        gh<_i1064.LogoutUseCase>(),
      ),
    );
    gh.factory<_i596.CraftsmenCubit>(
      () => _i596.CraftsmenCubit(gh<_i409.ServicesRepository>()),
    );
    gh.factory<_i430.ServiceDetailsCubit>(
      () => _i430.ServiceDetailsCubit(gh<_i409.ServicesRepository>()),
    );
    gh.factory<_i311.WorkerProfileCubit>(
      () => _i311.WorkerProfileCubit(gh<_i137.BookingRepository>()),
    );
    return this;
  }
}

class _$FirebaseModule extends _i527.FirebaseModule {}

class _$NetworkModule extends _i922.NetworkModule {}
