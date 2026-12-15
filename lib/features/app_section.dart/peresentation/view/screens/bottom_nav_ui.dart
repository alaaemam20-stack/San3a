import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:san_aa/core/di/service_locator.dart';
import 'package:san_aa/core/routes/app_router.dart';
import 'package:san_aa/core/widgets/san3a_bottom_nav_bar.dart';
import 'package:san_aa/features/app_section.dart/peresentation/view_model/app_section_cubit.dart';
import 'package:san_aa/features/app_section.dart/peresentation/view_model/app_section_state.dart';
import 'package:san_aa/features/home/presentation/view/screens/home_screen.dart';
import 'package:san_aa/features/home/presentation/view/screens/services_screen.dart';
import 'package:san_aa/features/home/presentation/view_model/home_cubit.dart';
import 'package:san_aa/features/orders/presentation/view/screens/my_orders_screen.dart';
import 'package:san_aa/features/orders/presentation/view_model/orders_cubit.dart';
import 'package:san_aa/features/profile/presentation/view/screens/profile_screen.dart';
import 'package:san_aa/features/profile/presentation/view_model/profile_cubit.dart';

class BottomNavUI extends StatelessWidget {
  final int initialIndex;

  const BottomNavUI({super.key, this.initialIndex = 0});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (_) => AppSectionCubit()..changeTab(initialIndex),
          ),
          BlocProvider(create: (_) => getIt<HomeCubit>()..loadHomeData()),
          BlocProvider(create: (_) => getIt<OrdersCubit>()..loadOrders()),
          BlocProvider(create: (_) => getIt<ProfileCubit>()..loadProfile()),
        ],
        child: BlocBuilder<AppSectionCubit, AppSectionState>(
          builder: (context, state) {
            return Scaffold(
              body: IndexedStack(
                index: state.currentIndex,
                children: const [
                  HomeScreen(),
                  ServicesScreen(),
                  MyOrdersScreen(),
                  ProfileScreen(),
                ],
              ),
              bottomNavigationBar: San3aBottomNavBar(
                currentIndex: state.currentIndex,
                onTap: (index) {
                  context.read<AppSectionCubit>().changeTab(index);
                },
                onCenterFabTap: () {
                  Navigator.pushNamed(context, AppRouter.craftsmen);
                },
              ),
            );
          },
        ),
      ),
    );
  }
}
