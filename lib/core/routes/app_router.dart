import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:san_aa/core/di/service_locator.dart';
import 'package:san_aa/features/app_section.dart/peresentation/view/screens/bottom_nav_ui.dart';
import 'package:san_aa/features/auth/peresentation/view/screen/forgot_password_screen.dart';
import 'package:san_aa/features/auth/peresentation/view/screen/login_screen.dart';
import 'package:san_aa/features/auth/peresentation/view/screen/register_screen.dart';
import 'package:san_aa/features/auth/peresentation/view_model/auth_cubit.dart';
import 'package:san_aa/features/booking/presentation/view/screens/worker_profile_screen.dart';
import 'package:san_aa/features/booking/presentation/view_model/worker_profile_cubit.dart';
import 'package:san_aa/features/home/domain/entity/category_entity.dart';
import 'package:san_aa/features/home/domain/entity/worker_entity.dart';
import 'package:san_aa/features/home/presentation/view/screens/offers_screen.dart';
import 'package:san_aa/features/home/presentation/view_model/offers_cubit.dart';
import 'package:san_aa/features/notifications/presentation/view/screens/notifications_screen.dart';
import 'package:san_aa/features/notifications/presentation/view_model/notifications_cubit.dart';
import 'package:san_aa/features/profile/presentation/view/screens/edit_profile_screen.dart';
import 'package:san_aa/features/profile/presentation/view_model/profile_cubit.dart';
import 'package:san_aa/features/services/presentation/view/screens/craftsmen_screen.dart';
import 'package:san_aa/features/services/presentation/view/screens/service_details_screen.dart';
import 'package:san_aa/features/services/presentation/view_model/craftsmen_cubit.dart';
import 'package:san_aa/features/services/presentation/view_model/service_details_cubit.dart';
import 'package:san_aa/features/splash/peresentation/view/splash.dart';
import 'package:san_aa/features/splash/peresentation/view_model/splash_cubit.dart';

abstract class AppRouter {
  static const String splash = '/';
  static const String login = '/login';

  static const String register = '/register';
  static const String forgotPassword = '/forgot-password';
  static const String appSection = '/app-section';
  static const String serviceDetails = '/service-details';
  static const String craftsmen = '/craftsmen';
  static const String workerProfile = '/worker-profile';
  static const String notifications = '/notifications';
  static const String editProfile = '/edit-profile';
  static const String offers = '/offers';

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case splash:
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (_) => getIt<SplashCubit>(),
            child: const SplashScreen(),
          ),
        );
      case login:
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (_) => getIt<AuthCubit>(),
            child: const LoginScreen(),
          ),
        );

      case register:
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (_) => getIt<AuthCubit>(),
            child: const RegisterScreen(),
          ),
        );

      case forgotPassword:
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (_) => getIt<AuthCubit>(),
            child: const ForgotPasswordScreen(),
          ),
        );
      case appSection:
        final initialIndex = settings.arguments as int? ?? 0;
        return MaterialPageRoute(
          builder: (_) => BottomNavUI(initialIndex: initialIndex),
        );

      case serviceDetails:
        final category = settings.arguments as CategoryEntity;
        final categoryId = int.tryParse(category.id) ?? 0;
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (_) =>
                getIt<ServiceDetailsCubit>()..loadServiceDetails(categoryId),
            child: ServiceDetailsScreen(category: category),
          ),
        );

      case craftsmen:
        final initialCategoryId = settings.arguments as int?;
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (_) =>
                getIt<CraftsmenCubit>()
                  ..loadCraftsmen(initialCategoryId: initialCategoryId),
            child: CraftsmenScreen(initialCategoryId: initialCategoryId),
          ),
        );

      case workerProfile:
        final worker = settings.arguments as WorkerEntity;
        final workerId = int.tryParse(worker.id) ?? 0;
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (_) =>
                getIt<WorkerProfileCubit>()..loadAvailability(workerId),
            child: WorkerProfileScreen(worker: worker),
          ),
        );

      case notifications:
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (_) => getIt<NotificationsCubit>()..loadNotifications(),
            child: const NotificationsScreen(),
          ),
        );

      case editProfile:
        final profileCubit = settings.arguments as ProfileCubit;
        return MaterialPageRoute(
          builder: (_) => BlocProvider.value(
            value: profileCubit,
            child: const EditProfileScreen(),
          ),
        );

      case offers:
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (_) => getIt<OffersCubit>()..loadOffers(),
            child: const OffersScreen(),
          ),
        );

      default:
        return MaterialPageRoute(
          builder: (_) =>
              const Scaffold(body: Center(child: Text('Page Not Found'))),
        );
    }
  }
}
