
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:san_aa/core/constants/app_colors.dart';
import 'package:san_aa/core/routes/app_router.dart';
import 'package:san_aa/features/splash/peresentation/view_model/splash_cubit.dart';
import 'package:san_aa/features/splash/peresentation/view_model/splash_state.dart';


class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();

    Future.delayed(const Duration(seconds: 3), () {
      if (!mounted) return;

      context.read<SplashCubit>().checkUserSession();
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<SplashCubit, SplashState>(
      listener: (context, state) {
        if (state is SplashAuthenticated) {
          Navigator.pushReplacementNamed(
            context,
            AppRouter.appSection,
          );
        } else if (state is SplashUnauthenticated) {
          Navigator.pushReplacementNamed(
            context,
            AppRouter.login,
          );
        }
      },
      child: Scaffold(
        backgroundColor: AppColors.secondary,
        body: Center(
          child: Image.asset(
            'assets/images/logo.png',
            width: 180,
            height: 180,
            fit: BoxFit.contain,
          ),
        ),
      ),
    );
  }
}
