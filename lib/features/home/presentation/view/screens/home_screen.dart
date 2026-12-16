import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:san_aa/core/constants/app_assets.dart';
import 'package:san_aa/core/constants/app_colors.dart';
import 'package:san_aa/core/routes/app_router.dart';
import 'package:san_aa/core/widgets/app_state_views.dart';
import 'package:san_aa/core/widgets/section_header.dart';
import 'package:san_aa/core/widgets/service_category_tile.dart';
import 'package:san_aa/core/widgets/worker_card.dart';
import 'package:san_aa/features/app_section.dart/peresentation/view_model/app_section_cubit.dart';
import 'package:san_aa/features/home/domain/entity/offer_entity.dart';
import 'package:san_aa/features/home/presentation/view_model/home_cubit.dart';
import 'package:san_aa/features/home/presentation/view_model/home_state.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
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
          final topWorkers = loaded.workers.take(5).toList();
          final OfferEntity? activeOffer = loaded.offers.isNotEmpty
              ? loaded.offers.first
              : null;

          return RefreshIndicator(
            color: AppColors.maroon,
            onRefresh: () => context.read<HomeCubit>().loadHomeData(),
            child: SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _HomeHeader(userName: loaded.userName),
                  SizedBox(height: 18.h),
                  if (activeOffer != null) ...[
                    _PromoOfferBanner(
                      offer: activeOffer,
                      onCtaTap: () {
                        Navigator.pushNamed(context, AppRouter.offers);
                      },
                    ),
                    SizedBox(height: 22.h),
                  ],
                  SectionHeader(
                    title: 'الخدمات',
                    actionLabel: 'عرض المزيد',
                    onActionTap: () {
                      context.read<AppSectionCubit>().changeTab(1);
                    },
                  ),
                  SizedBox(height: 12.h),
                  if (loaded.categories.isEmpty)
                    const AppEmptyView(
                      title: 'لا توجد خدمات متاحة حالياً',
                      icon: Icons.handyman_outlined,
                    )
                  else
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: [
                          for (
                            int i = 0;
                            i < loaded.categories.length;
                            i++
                          ) ...[
                            if (i > 0) SizedBox(width: 12.w),
                            ServiceCategoryTile(
                              width: 96.w,
                              name: loaded.categories[i].name,
                              iconKey: loaded.categories[i].icon,
                              onTap: () {
                                Navigator.pushNamed(
                                  context,
                                  AppRouter.serviceDetails,
                                  arguments: loaded.categories[i],
                                );
                              },
                            ),
                          ],
                        ],
                      ),
                    ),
                  SizedBox(height: 24.h),
                  SectionHeader(
                    title: 'الحرفيين الأكثر طلبًا',
                    actionLabel: 'عرض المزيد',
                    onActionTap: () {
                      Navigator.pushNamed(context, AppRouter.craftsmen);
                    },
                  ),
                  SizedBox(height: 12.h),
                  if (topWorkers.isEmpty)
                    const AppEmptyView(
                      title: 'لا يوجد حرفيون متاحون حالياً',
                      icon: Icons.engineering_outlined,
                    )
                  else
                    ListView.separated(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: topWorkers.length,
                      separatorBuilder: (_, _) => SizedBox(height: 12.h),
                      itemBuilder: (context, index) {
                        final worker = topWorkers[index];
                        return WorkerCard(
                          name: worker.name,
                          job: worker.job,
                          avatarPath: worker.avatar,
                          rating: worker.rate,
                          reviewsCount: worker.reviewsCount,
                          completedJobsCount: worker.completedJobsCount,
                          onTap: () {
                            Navigator.pushNamed(
                              context,
                              AppRouter.workerProfile,
                              arguments: worker,
                            );
                          },
                        );
                      },
                    ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class _HomeHeader extends StatelessWidget {
  final String? userName;

  const _HomeHeader({this.userName});

  @override
  Widget build(BuildContext context) {
    final greetingName = (userName != null && userName!.trim().isNotEmpty)
        ? userName!.trim()
        : 'بك';

    return Row(
      children: [
        InkWell(
          onTap: () => context.read<AppSectionCubit>().changeTab(3),
          customBorder: const CircleBorder(),
          child: CircleAvatar(
            radius: 22.r,
            backgroundImage: const AssetImage(AppAssets.personalProfile),
            backgroundColor: AppColors.creamSurface,
          ),
        ),
        SizedBox(width: 12.w),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'اهلا يا $greetingName',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textPrimary,
                ),
              ),
              SizedBox(height: 2.h),
              Row(
                children: [
                  Icon(
                    Icons.location_on_outlined,
                    size: 14.r,
                    color: AppColors.primary,
                  ),
                  SizedBox(width: 4.w),
                  Expanded(
                    child: Text(
                      'مصر',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 12.sp,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        InkWell(
          onTap: () {
            Navigator.pushNamed(context, AppRouter.notifications);
          },
          borderRadius: BorderRadius.circular(12.r),
          child: Container(
            width: 42.r,
            height: 42.r,
            decoration: BoxDecoration(
              color: AppColors.creamSurface,
              borderRadius: BorderRadius.circular(12.r),
              border: Border.all(color: AppColors.cardBorder),
            ),
            child: Icon(
              Icons.notifications_none_rounded,
              color: AppColors.maroon,
              size: 22.r,
            ),
          ),
        ),
      ],
    );
  }
}

class _PromoOfferBanner extends StatelessWidget {
  final OfferEntity offer;
  final VoidCallback onCtaTap;

  const _PromoOfferBanner({required this.offer, required this.onCtaTap});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: AppColors.maroon,
        borderRadius: BorderRadius.circular(18.r),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  offer.title,
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.bold,
                    color: AppColors.goldAccent,
                  ),
                ),
                SizedBox(height: 6.h),
                Text(
                  offer.description,
                  style: TextStyle(
                    fontSize: 13.sp,
                    color: AppColors.white,
                    height: 1.4,
                  ),
                ),
                SizedBox(height: 14.h),
                ElevatedButton(
                  onPressed: onCtaTap,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.goldAccent,
                    foregroundColor: AppColors.maroon,
                    minimumSize: Size(120.w, 38.h),
                    padding: EdgeInsets.symmetric(
                      horizontal: 16.w,
                      vertical: 8.h,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20.r),
                    ),
                  ),
                  child: Text(
                    offer.ctaLabel.isNotEmpty ? offer.ctaLabel : 'احجز دلوقتي',
                    style: TextStyle(
                      fontSize: 13.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(width: 12.w),
          ClipRRect(
            borderRadius: BorderRadius.circular(14.r),
            child: Image.asset(
              AppAssets.homePromo,
              width: 96.r,
              height: 112.r,
              fit: BoxFit.cover,
            ),
          ),
        ],
      ),
    );
  }
}
