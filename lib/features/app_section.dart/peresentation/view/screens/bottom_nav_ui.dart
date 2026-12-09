import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:san_aa/core/constants/app_colors.dart';
import 'package:san_aa/features/app_section.dart/peresentation/view_model/app_section_cubit.dart';
import 'package:san_aa/features/app_section.dart/peresentation/view_model/app_section_state.dart';


// Import screens


class BottomNavUI extends StatelessWidget {
  const BottomNavUI({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => AppSectionCubit(),
      child: BlocBuilder<AppSectionCubit, AppSectionState>(
        builder: (context, state) {
          return Scaffold(
            body: IndexedStack(
              index: state?.currentIndex,
              children: const [
                // HomeScreen(),
                // ServicesScreen(),
                // MyRequestsScreen(),
                // ProfileScreen(),
              ],
            ),

            bottomNavigationBar: BottomNavigationBar(
              type: BottomNavigationBarType.fixed,
              currentIndex: state.currentIndex,
              onTap: (index) {
                context.read<AppSectionCubit>().changeTab(index);
              },
              selectedItemColor: AppColors.primary,
              unselectedItemColor: AppColors.textSecondary,
              backgroundColor: AppColors.surface,
              items: const [
                BottomNavigationBarItem(
                  icon: Icon(Icons.home_outlined),
                  activeIcon: Icon(Icons.home),
                  label: 'Home',
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.handyman_outlined),
                  activeIcon: Icon(Icons.handyman),
                  label: 'Services',
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.receipt_long_outlined),
                  activeIcon: Icon(Icons.receipt_long),
                  label: 'My Requests',
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.person_outline),
                  activeIcon: Icon(Icons.person),
                  label: 'Profile',
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}