import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:san_aa/core/constants/app_colors.dart';
import 'package:san_aa/core/routes/app_router.dart';
import 'package:san_aa/core/widgets/app_back_header.dart';
import 'package:san_aa/core/widgets/app_state_views.dart';
import 'package:san_aa/core/widgets/service_category_tile.dart';
import 'package:san_aa/features/app_section.dart/peresentation/view_model/app_section_cubit.dart';
import 'package:san_aa/features/home/presentation/view_model/home_cubit.dart';
import 'package:san_aa/features/home/presentation/view_model/home_state.dart';

class ServicesScreen extends StatelessWidget {
  const ServicesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        children: [
          AppBackHeader(
            title: 'الخدمات',
            subtitle: 'اختار الخدمه اللي محتاج الصنايعي يجيلك ليها',
            onBack: () => context.read<AppSectionCubit>().changeTab(0),
          ),
          Expanded(
            child: BlocBuilder<HomeCubit, HomeState>(
              builder: (context, state) {
                if (state is HomeLoading || state is HomeInitial) {
                  return const AppLoadingView();
                }

                if (state is HomeError) {
                  return AppErrorView(
                    message: state.message,
                    onRetry: () => context.read<HomeCubit>().loadHomeData(),
                  );
                }

                final loaded = state as HomeLoaded;
                if (loaded.categories.isEmpty) {
                  return const AppEmptyView(
                    title: 'لا توجد خدمات متاحة حالياً',
                    icon: Icons.handyman_outlined,
                  );
                }

                return RefreshIndicator(
                  color: AppColors.maroon,
                  onRefresh: () => context.read<HomeCubit>().loadHomeData(),
                  child: GridView.builder(
                    padding: EdgeInsets.symmetric(
                      horizontal: 20.w,
                      vertical: 12.h,
                    ),
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 14.w,
                      mainAxisSpacing: 14.h,
                      childAspectRatio: 1.1,
                    ),
                    itemCount: loaded.categories.length,
                    itemBuilder: (context, index) {
                      final category = loaded.categories[index];
                      return ServiceCategoryTile(
                        name: category.name,
                        iconKey: category.icon,
                        onTap: () {
                          Navigator.pushNamed(
                            context,
                            AppRouter.serviceDetails,
                            arguments: category,
                          );
                        },
                      );
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
