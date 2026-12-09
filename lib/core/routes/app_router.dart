
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:san_aa/core/di/service_locator.dart';
import 'package:san_aa/features/app_section.dart/peresentation/view/screens/bottom_nav_ui.dart';
import 'package:san_aa/features/auth/peresentation/view/screen/login_screen.dart';
import 'package:san_aa/features/auth/peresentation/view/screen/register_screen.dart';
import 'package:san_aa/features/splash/peresentation/view/splash.dart';
import 'package:san_aa/features/splash/peresentation/view_model/splash_cubit.dart';



abstract class AppRouter {
   static const String splash = '/';
  static const String login = '/login';
 
  static const String register = '/register';
  static const String appSection = '/app-section';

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
          builder: (_) => const LoginScreen(),
        );

      case register:
        return MaterialPageRoute(
         builder: (_) => const RegisterScreen(),
        );
        case appSection:
  return MaterialPageRoute(
    builder: (_) => const BottomNavUI(),
  );

      default:
        return MaterialPageRoute(
          builder: (_) => const Scaffold(
            body: Center(
              child: Text('Page Not Found'),
            ),
          ),
        );
    }
  }
}
