import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:san_aa/core/constants/app_assets.dart';
import 'package:san_aa/core/constants/app_colors.dart';
import 'package:san_aa/core/routes/app_router.dart';
import 'package:san_aa/core/widgets/app_state_views.dart';
import 'package:san_aa/core/widgets/custom_button.dart';
import 'package:san_aa/core/widgets/section_header.dart';
import 'package:san_aa/core/widgets/service_category_tile.dart';
import 'package:san_aa/core/widgets/worker_card.dart';
import 'package:san_aa/features/home/domain/entity/category_entity.dart';
import 'package:san_aa/features/services/domain/entity/service_entity.dart';
import 'package:san_aa/features/services/presentation/view_model/service_details_cubit.dart';
import 'package:san_aa/features/services/presentation/view_model/service_details_state.dart';

class ServiceDetailsScreen extends StatelessWidget {
  final CategoryEntity category;

  const ServiceDetailsScreen({super.key, required this.category});

  @override
  Widget build(BuildContext context) {
    final categoryId = int.tryParse(category.id) ?? 0;

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: AppColors.background,
        body: BlocBuilder<ServiceDetailsCubit, ServiceDetailsState>(
          builder: (context, state) {
            if (state is ServiceDetailsLoading ||
                state is ServiceDetailsInitial) {
              return const AppLoadingView();
            }

            if (state is ServiceDetailsError) {
              return SafeArea(
                child: Column(
                  children: [
                    Align(
                      alignment: AlignmentDirectional.centerStart,
                      child: IconButton(
                        onPressed: () => Navigator.maybePop(context),
                        icon: const Icon(Icons.chevron_left_rounded),
                      ),
                    ),
                    Expanded(
                      child: AppErrorView(
                        message: state.message,
                        onRetry: () => context
                            .read<ServiceDetailsCubit>()
                            .loadServiceDetails(categoryId),
                      ),
                    ),
                  ],
                ),
              );
            }

            final loaded = state as ServiceDetailsLoaded;
            final service = loaded.service;
            final topWorkers = loaded.topWorkers.take(2).toList();

            return Column(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Stack(
                          children: [
                            Image.asset(
                              AppAssets.resolveServiceImage(service?.heroImage),
                              width: double.infinity,
                              height: 230.h,
                              fit: BoxFit.cover,
                            ),
                            SafeArea(
                              child: Padding(
                                padding: EdgeInsets.all(16.r),
                                child: InkWell(
                                  onTap: () => Navigator.maybePop(context),
                                  borderRadius: BorderRadius.circular(20.r),
                                  child: Container(
                                    width: 38.r,
                                    height: 38.r,
                                    decoration: const BoxDecoration(
                                      color: AppColors.white,
                                      shape: BoxShape.circle,
                                    ),
                                    child: Icon(
                                      Icons.chevron_left_rounded,
                                      color: AppColors.maroon,
                                      size: 24.r,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                        Transform.translate(
                          offset: Offset(0, -20.h),
                          child: Container(
                            decoration: BoxDecoration(
                              color: AppColors.background,
                              borderRadius: BorderRadius.vertical(
                                top: Radius.circular(24.r),
                              ),
                            ),
                            padding: EdgeInsets.fromLTRB(20.w, 22.h, 20.w, 8.h),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Icon(
                                      ServiceCategoryTile.resolveCategoryIcon(
                                        category.icon,
                                      ),
                                      color: AppColors.maroon,
                                      size: 24.r,
                                    ),
                                    SizedBox(width: 8.w),
                                    Expanded(
                                      child: Text(
                                        service?.name ?? category.name,
                                        style: TextStyle(
                                          fontSize: 20.sp,
                                          fontWeight: FontWeight.bold,
                                          color: AppColors.maroon,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                if (service != null) ...[
                                  if (service.tagline.isNotEmpty) ...[
                                    SizedBox(height: 8.h),
                                    Text(
                                      service.tagline,
                                      style: TextStyle(
                                        fontSize: 15.sp,
                                        fontWeight: FontWeight.bold,
                                        color: AppColors.textPrimary,
                                      ),
                                    ),
                                  ],
                                  if (service.description.isNotEmpty) ...[
                                    SizedBox(height: 6.h),
                                    Text(
                                      service.description,
                                      style: TextStyle(
                                        fontSize: 13.sp,
                                        color: AppColors.textSecondary,
                                        height: 1.5,
                                      ),
                                    ),
                                  ],
                                  SizedBox(height: 20.h),
                                  Text(
                                    'الخدمة بتشمل إيه؟',
                                    style: TextStyle(
                                      fontSize: 16.sp,
                                      fontWeight: FontWeight.bold,
                                      color: AppColors.maroon,
                                    ),
                                  ),
                                  SizedBox(height: 12.h),
                                  _IncludedServicesGrid(
                                    items: service.includedServices,
                                  ),
                                  if (service.costNote.isNotEmpty) ...[
                                    SizedBox(height: 10.h),
                                    Text(
                                      service.costNote,
                                      style: TextStyle(
                                        fontSize: 12.sp,
                                        color: AppColors.textSecondary,
                                      ),
                                    ),
                                  ],
                                ],
                                SizedBox(height: 24.h),
                                SectionHeader(
                                  title: 'الأعلى تقييمًا',
                                  subtitle: 'حرفيين يساعدوك تخلص شغلك باطمئنان',
                                  actionLabel: 'عرض الكل',
                                  onActionTap: () {
                                    Navigator.pushNamed(
                                      context,
                                      AppRouter.craftsmen,
                                      arguments: categoryId,
                                    );
                                  },
                                ),
                                SizedBox(height: 12.h),
                                if (topWorkers.isEmpty)
                                  const AppEmptyView(
                                    title: 'لا يوجد حرفيون لهذا القسم حالياً',
                                    icon: Icons.engineering_outlined,
                                  )
                                else
                                  ListView.separated(
                                    shrinkWrap: true,
                                    physics:
                                        const NeverScrollableScrollPhysics(),
                                    itemCount: topWorkers.length,
                                    separatorBuilder: (_, _) =>
                                        SizedBox(height: 10.h),
                                    itemBuilder: (context, index) {
                                      final worker = topWorkers[index];
                                      return WorkerCard(
                                        name: worker.name,
                                        job: worker.job,
                                        avatarPath: worker.avatar,
                                        rating: worker.rate,
                                        reviewsCount: worker.reviewsCount,
                                        completedJobsCount:
                                            worker.completedJobsCount,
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
                        ),
                      ],
                    ),
                  ),
                ),
                SafeArea(
                  top: false,
                  child: Padding(
                    padding: EdgeInsets.fromLTRB(20.w, 8.h, 20.w, 16.h),
                    child: CustomButton(
                      text: 'عرض كل حرفيي ${category.name}',
                      backgroundColor: AppColors.maroon,
                      textColor: AppColors.white,
                      onPressed: () {
                        Navigator.pushNamed(
                          context,
                          AppRouter.craftsmen,
                          arguments: categoryId,
                        );
                      },
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _IncludedServicesGrid extends StatelessWidget {
  final List<IncludedServiceEntity> items;

  const _IncludedServicesGrid({required this.items});

  @override
  Widget build(BuildContext context) {
    if (items.isEmpty) {
      return const SizedBox.shrink();
    }

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: items.length,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 10.w,
        mainAxisSpacing: 10.h,
        childAspectRatio: 1.55,
      ),
      itemBuilder: (context, index) {
        final item = items[index];
        return Container(
          padding: EdgeInsets.all(12.r),
          decoration: BoxDecoration(
            color: AppColors.creamSurface,
            borderRadius: BorderRadius.circular(12.r),
            border: Border.all(color: AppColors.cardBorder),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                item.name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 13.sp,
                  fontWeight: FontWeight.bold,
                  color: AppColors.maroon,
                ),
              ),
              SizedBox(height: 4.h),
              Text(
                item.description,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 11.sp,
                  color: AppColors.textSecondary,
                  height: 1.35,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
