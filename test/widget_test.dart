import 'package:dartz/dartz.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:san_aa/core/di/service_locator.dart';
import 'package:san_aa/core/failure/failure.dart';
import 'package:san_aa/core/routes/app_router.dart';
import 'package:san_aa/core/widgets/san3a_bottom_nav_bar.dart';
import 'package:san_aa/features/app_section.dart/peresentation/view/screens/bottom_nav_ui.dart';
import 'package:san_aa/features/app_section.dart/peresentation/view_model/app_section_cubit.dart';
import 'package:san_aa/features/auth/domain/entity/user_entity.dart';
import 'package:san_aa/features/auth/domain/repo/auth_repo.dart';
import 'package:san_aa/features/auth/domain/usecase/login_use_case.dart';
import 'package:san_aa/features/auth/domain/usecase/logout_use_case.dart';
import 'package:san_aa/features/auth/domain/usecase/register_use_case.dart';
import 'package:san_aa/features/auth/domain/usecase/reset_password_use_case.dart';
import 'package:san_aa/features/auth/peresentation/view/screen/forgot_password_screen.dart';
import 'package:san_aa/features/auth/peresentation/view/screen/login_screen.dart';
import 'package:san_aa/features/auth/peresentation/view/screen/register_screen.dart';
import 'package:san_aa/features/auth/peresentation/view_model/auth_cubit.dart';
import 'package:san_aa/features/booking/domain/entity/booking_entity.dart';
import 'package:san_aa/features/home/domain/entity/category_entity.dart';
import 'package:san_aa/features/home/domain/entity/offer_entity.dart';
import 'package:san_aa/features/home/domain/entity/worker_entity.dart';
import 'package:san_aa/features/home/domain/repo/home_repository.dart';
import 'package:san_aa/features/home/presentation/view_model/home_cubit.dart';
import 'package:san_aa/features/orders/domain/repo/orders_repository.dart';
import 'package:san_aa/features/orders/presentation/view_model/orders_cubit.dart';
import 'package:san_aa/features/profile/domain/entity/profile_entity.dart';
import 'package:san_aa/features/profile/domain/repo/profile_repository.dart';
import 'package:san_aa/features/profile/presentation/view_model/profile_cubit.dart';
import 'package:san_aa/features/services/domain/repo/services_repository.dart';
import 'package:san_aa/features/services/presentation/view/screens/craftsmen_screen.dart';
import 'package:san_aa/features/services/presentation/view_model/craftsmen_cubit.dart';

class _StubAuthRepo implements AuthRepository {
  bool shouldRegisterFail = false;

  @override
  Future<Either<Failure, UserEntity>> login({
    required String email,
    required String password,
  }) async => const Left(Failure('stub'));

  @override
  Future<Either<Failure, void>> logout() async => const Right(null);

  @override
  Future<Either<Failure, UserEntity>> register({
    required String fullName,
    required String email,
    required String phone,
    required String password,
  }) async {
    if (shouldRegisterFail) {
      return const Left(Failure('This email is already registered.'));
    }
    return const Right(
      UserEntity(
        id: 'uid_1',
        fullName: 'Alaa',
        email: 'alaa@gmail.com',
        phone: '01012345678',
      ),
    );
  }

  @override
  Future<Either<Failure, void>> resetPassword({required String email}) async =>
      const Right(null);
}

class _StubHomeRepo implements HomeRepository {
  @override
  Future<Either<Failure, HomeDataBundle>> getHomeData() async {
    return const Right(
      HomeDataBundle(
        categories: [
          CategoryEntity(
            id: '1',
            name: 'سباكة',
            icon: 'wrench',
            isActive: true,
            displayOrder: 1,
          ),
        ],
        offers: [
          OfferEntity(
            id: '1',
            title: 'عرض الأسبوع',
            description: 'خصم 30%',
            discountPercent: 30,
            ctaLabel: 'احجز دلوقتي',
            image: '',
            isActive: true,
            displayOrder: 1,
          ),
        ],
        workers: [
          WorkerEntity(
            id: '1',
            name: 'أحمد محمد',
            avatar: '',
            job: 'سباك',
            address: 'مدينة نصر',
            rate: 4.8,
            mission: 'إصلاح تسربات',
            price: 200,
            categoryId: 1,
            reviewsCount: 0,
            completedJobsCount: 0,
            isVerified: false,
          ),
        ],
        userName: 'Alaa',
      ),
    );
  }
}

class _StubOrdersRepo implements OrdersRepository {
  @override
  Future<Either<Failure, List<BookingEntity>>> getBookings() async {
    return const Right([]);
  }
}

class _StubProfileRepo implements ProfileRepository {
  @override
  Future<Either<Failure, ProfileEntity>> getProfile() async => const Right(
    ProfileEntity(
      id: 'uid_1',
      fullName: 'Alaa',
      email: 'alaa@gmail.com',
      phone: '',
    ),
  );

  @override
  Future<Either<Failure, void>> logout() async => const Right(null);

  @override
  Future<Either<Failure, ProfileEntity>> updateProfile({
    required String fullName,
    required String phone,
    required String address,
  }) async => getProfile();
}

class _StubServicesRepo implements ServicesRepository {
  @override
  Future<Either<Failure, CraftsmenBundle>> getCraftsmenData() async {
    return const Right(
      CraftsmenBundle(
        categories: [
          CategoryEntity(
            id: '1',
            name: 'سباكة',
            icon: 'wrench',
            isActive: true,
            displayOrder: 1,
          ),
        ],
        workers: [
          WorkerEntity(
            id: '1',
            name: 'أحمد محمد',
            avatar: '',
            job: 'سباك',
            address: 'مدينة نصر',
            rate: 4.8,
            mission: 'إصلاح تسربات',
            price: 200,
            categoryId: 1,
            reviewsCount: 0,
            completedJobsCount: 0,
            isVerified: false,
          ),
        ],
      ),
    );
  }

  @override
  Future<Either<Failure, ServiceDetailsBundle>> getServiceDetails(
    int categoryId,
  ) async => const Right(ServiceDetailsBundle(service: null, topWorkers: []));
}

late _StubAuthRepo _authRepo;

void main() {
  setUp(() async {
    await getIt.reset();
    _authRepo = _StubAuthRepo();
    getIt.registerFactory<AuthCubit>(
      () => AuthCubit(
        LoginUseCase(_authRepo),
        RegisterUseCase(_authRepo),
        ResetPasswordUseCase(_authRepo),
        LogoutUseCase(_authRepo),
      ),
    );
    getIt.registerFactory<HomeCubit>(() => HomeCubit(_StubHomeRepo()));
    getIt.registerFactory<OrdersCubit>(() => OrdersCubit(_StubOrdersRepo()));
    getIt.registerFactory<ProfileCubit>(() => ProfileCubit(_StubProfileRepo()));
    getIt.registerFactory<CraftsmenCubit>(
      () => CraftsmenCubit(_StubServicesRepo()),
    );
  });

  tearDown(() async {
    await getIt.reset();
  });

  test('AppSectionCubit ignores out-of-bounds tab indices', () {
    final cubit = AppSectionCubit();
    expect(cubit.state.currentIndex, 0);

    cubit.changeTab(-1);
    expect(cubit.state.currentIndex, 0);

    cubit.changeTab(4);
    expect(cubit.state.currentIndex, 0);

    cubit.changeTab(2);
    expect(cubit.state.currentIndex, 2);
    cubit.close();
  });

  testWidgets('BottomNavUI switches across all 4 tabs without RangeError', (
    tester,
  ) async {
    await tester.pumpWidget(
      ScreenUtilInit(
        designSize: const Size(402, 874),
        builder: (_, _) => const MaterialApp(home: BottomNavUI()),
      ),
    );
    await tester.pumpAndSettle();

    final navBar = find.byType(San3aBottomNavBar);
    expect(navBar, findsOneWidget);
    final navRect = tester.getRect(navBar);
    expect(navRect.bottom, closeTo(600.0, 1.0));
    expect(navRect.height, lessThan(90.0));
    await tester.tap(
      find.descendant(of: navBar, matching: find.text('الخدمات')),
    );
    await tester.pump();
    await tester.tap(
      find.descendant(of: navBar, matching: find.text('طلباتي')),
    );
    await tester.pump();
    await tester.tap(
      find.descendant(of: navBar, matching: find.text('الحساب')),
    );
    await tester.pump();
    await tester.tap(
      find.descendant(of: navBar, matching: find.text('الرئيسية')),
    );
    await tester.pump();

    expect(tester.takeException(), isNull);
  });

  testWidgets('AppRouter provides AuthCubit to Login and Register routes', (
    tester,
  ) async {
    await tester.pumpWidget(
      ScreenUtilInit(
        designSize: const Size(402, 874),
        builder: (_, _) => MaterialApp(
          initialRoute: AppRouter.login,
          onGenerateInitialRoutes: (_) => [
            AppRouter.generateRoute(const RouteSettings(name: AppRouter.login)),
          ],
          onGenerateRoute: AppRouter.generateRoute,
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.byType(LoginScreen), findsOneWidget);
    expect(tester.takeException(), isNull);

    await tester.ensureVisible(find.text('إنشاء حساب'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('إنشاء حساب'));
    await tester.pumpAndSettle();

    expect(find.byType(RegisterScreen), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('Center bottom nav icon opens CraftsmenScreen via AppRouter', (
    tester,
  ) async {
    await tester.pumpWidget(
      ScreenUtilInit(
        designSize: const Size(402, 874),
        builder: (_, _) => MaterialApp(
          initialRoute: AppRouter.appSection,
          onGenerateInitialRoutes: (_) => [
            AppRouter.generateRoute(
              const RouteSettings(name: AppRouter.appSection),
            ),
          ],
          onGenerateRoute: AppRouter.generateRoute,
        ),
      ),
    );
    await tester.pumpAndSettle();

    final navBar = find.byType(San3aBottomNavBar);
    expect(navBar, findsOneWidget);

    await tester.tap(
      find.descendant(
        of: navBar,
        matching: find.byIcon(Icons.engineering_rounded),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.byType(CraftsmenScreen), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets(
    'Successful registration shows message and navigates to LoginScreen',
    (tester) async {
      await tester.pumpWidget(
        ScreenUtilInit(
          designSize: const Size(402, 874),
          builder: (_, _) => MaterialApp(
            initialRoute: AppRouter.register,
            onGenerateInitialRoutes: (_) => [
              AppRouter.generateRoute(
                const RouteSettings(name: AppRouter.register),
              ),
            ],
            onGenerateRoute: AppRouter.generateRoute,
          ),
        ),
      );
      await tester.pumpAndSettle();

      final fields = find.byType(TextFormField);
      await tester.enterText(fields.at(0), 'Alaa Khaled');
      await tester.enterText(fields.at(1), 'alaa@gmail.com');
      await tester.enterText(fields.at(2), '01012345678');
      await tester.enterText(fields.at(3), 'password123');
      await tester.enterText(fields.at(4), 'password123');

      final submitBtn = find.widgetWithText(ElevatedButton, 'إنشاء حساب');
      await tester.ensureVisible(submitBtn);
      await tester.pumpAndSettle();
      await tester.tap(submitBtn);
      await tester.pumpAndSettle();

      expect(find.byType(LoginScreen), findsOneWidget);
      expect(find.byType(RegisterScreen), findsNothing);
      expect(
        find.text('تم إنشاء الحساب بنجاح، يمكنك تسجيل الدخول الآن'),
        findsOneWidget,
      );
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets('Failed registration stays on RegisterScreen and shows error', (
    tester,
  ) async {
    _authRepo.shouldRegisterFail = true;

    await tester.pumpWidget(
      ScreenUtilInit(
        designSize: const Size(402, 874),
        builder: (_, _) => MaterialApp(
          initialRoute: AppRouter.register,
          onGenerateInitialRoutes: (_) => [
            AppRouter.generateRoute(
              const RouteSettings(name: AppRouter.register),
            ),
          ],
          onGenerateRoute: AppRouter.generateRoute,
        ),
      ),
    );
    await tester.pumpAndSettle();

    final fields = find.byType(TextFormField);
    await tester.enterText(fields.at(0), 'Alaa Khaled');
    await tester.enterText(fields.at(1), 'alaa@gmail.com');
    await tester.enterText(fields.at(2), '01012345678');
    await tester.enterText(fields.at(3), 'password123');
    await tester.enterText(fields.at(4), 'password123');

    final submitBtn = find.widgetWithText(ElevatedButton, 'إنشاء حساب');
    await tester.ensureVisible(submitBtn);
    await tester.pumpAndSettle();
    await tester.tap(submitBtn);
    await tester.pumpAndSettle();

    expect(find.byType(RegisterScreen), findsOneWidget);
    expect(find.byType(LoginScreen), findsNothing);
    expect(find.text('This email is already registered.'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets(
    'ForgotPasswordScreen opens from LoginScreen and sends reset link',
    (tester) async {
      await tester.pumpWidget(
        ScreenUtilInit(
          designSize: const Size(402, 874),
          builder: (_, _) => MaterialApp(
            initialRoute: AppRouter.login,
            onGenerateInitialRoutes: (_) => [
              AppRouter.generateRoute(
                const RouteSettings(name: AppRouter.login),
              ),
            ],
            onGenerateRoute: AppRouter.generateRoute,
          ),
        ),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.text('نسيت كلمة المرور؟'));
      await tester.pumpAndSettle();

      expect(find.byType(ForgotPasswordScreen), findsOneWidget);

      await tester.enterText(find.byType(TextFormField), 'alaa@gmail.com');
      final submitBtn = find.widgetWithText(
        ElevatedButton,
        'إرسال رابط إعادة التعيين',
      );
      await tester.ensureVisible(submitBtn);
      await tester.pumpAndSettle();
      await tester.tap(submitBtn);
      await tester.pumpAndSettle();

      expect(find.text('تم إرسال الرابط بنجاح!'), findsOneWidget);
      expect(find.text('العودة لتسجيل الدخول'), findsOneWidget);
      expect(tester.takeException(), isNull);
    },
  );
}
