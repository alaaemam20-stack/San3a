import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:san_aa/core/constants/app_colors.dart';
import 'package:san_aa/core/routes/app_router.dart';
import 'package:san_aa/core/widgets/app_back_header.dart';
import 'package:san_aa/core/widgets/app_state_views.dart';
import 'package:san_aa/core/widgets/custom_text_form_field.dart';
import 'package:san_aa/core/widgets/worker_card.dart';
import 'package:san_aa/features/services/presentation/view_model/craftsmen_cubit.dart';
import 'package:san_aa/features/services/presentation/view_model/craftsmen_state.dart';

class CraftsmenScreen extends StatefulWidget {
  final int? initialCategoryId;

  const CraftsmenScreen({super.key, this.initialCategoryId});

  @override
  State<CraftsmenScreen> createState() => _CraftsmenScreenState();
}

class _CraftsmenScreenState extends State<CraftsmenScreen> {
  final _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _showSortSheet(
    BuildContext screenContext,
    CraftsmenSortOption currentSort,
  ) async {
    await showModalBottomSheet<void>(
      context: screenContext,
      backgroundColor: AppColors.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
      ),
      builder: (sheetContext) {
        return Directionality(
          textDirection: TextDirection.rtl,
          child: SafeArea(
            child: Padding(
              padding: EdgeInsets.all(20.r),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'ترتيب الحرفيين',
                    style: TextStyle(
                      fontSize: 17.sp,
                      fontWeight: FontWeight.bold,
                      color: AppColors.maroon,
                    ),
                  ),
                  SizedBox(height: 12.h),
                  ListTile(
                    leading: Icon(
                      Icons.star_rounded,
                      color: currentSort == CraftsmenSortOption.highestRated
                          ? AppColors.maroon
                          : AppColors.textSecondary,
                    ),
                    title: const Text('الأعلى تقييمًا'),
                    trailing: currentSort == CraftsmenSortOption.highestRated
                        ? const Icon(Icons.check, color: AppColors.maroon)
                        : null,
                    onTap: () {
                      screenContext.read<CraftsmenCubit>().updateSortOption(
                        CraftsmenSortOption.highestRated,
                      );
                      Navigator.pop(sheetContext);
                    },
                  ),
                  ListTile(
                    leading: Icon(
                      Icons.payments_outlined,
                      color: currentSort == CraftsmenSortOption.lowestPrice
                          ? AppColors.maroon
                          : AppColors.textSecondary,
                    ),
                    title: const Text('الأقل سعرًا'),
                    trailing: currentSort == CraftsmenSortOption.lowestPrice
                        ? const Icon(Icons.check, color: AppColors.maroon)
                        : null,
                    onTap: () {
                      screenContext.read<CraftsmenCubit>().updateSortOption(
                        CraftsmenSortOption.lowestPrice,
                      );
                      Navigator.pop(sheetContext);
                    },
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: AppColors.background,
        body: SafeArea(
          child: Column(
            children: [
              const AppBackHeader(
                title: 'الحرفيون',
                subtitle: 'دور على الحرفي المناسب لشغلك',
              ),
              Expanded(
                child: BlocBuilder<CraftsmenCubit, CraftsmenState>(
                  builder: (context, state) {
                    if (state is CraftsmenLoading ||
                        state is CraftsmenInitial) {
                      return const AppLoadingView();
                    }

                    if (state is CraftsmenError) {
                      return AppErrorView(
                        message: state.message,
                        onRetry: () =>
                            context.read<CraftsmenCubit>().loadCraftsmen(
                              initialCategoryId: widget.initialCategoryId,
                            ),
                      );
                    }

                    final loaded = state as CraftsmenLoaded;

                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 20.w),
                          child: Row(
                            children: [
                              Expanded(
                                child: CustomTextFormField(
                                  controller: _searchController,
                                  hintText: 'ابحث باسم الحرفي أو التخصص',
                                  fillColor: AppColors.surface,
                                  action: TextInputAction.search,
                                  prefixIcon: Icon(
                                    Icons.search_rounded,
                                    color: AppColors.textSecondary,
                                    size: 20.r,
                                  ),
                                  onChanged: (value) {
                                    context
                                        .read<CraftsmenCubit>()
                                        .updateSearchQuery(value ?? '');
                                  },
                                ),
                              ),
                              SizedBox(width: 10.w),
                              InkWell(
                                onTap: () =>
                                    _showSortSheet(context, loaded.sortOption),
                                borderRadius: BorderRadius.circular(12.r),
                                child: Container(
                                  width: 48.r,
                                  height: 48.r,
                                  decoration: BoxDecoration(
                                    color: AppColors.maroon,
                                    borderRadius: BorderRadius.circular(12.r),
                                  ),
                                  child: Icon(
                                    Icons.tune_rounded,
                                    color: AppColors.white,
                                    size: 22.r,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: 14.h),
                        SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          padding: EdgeInsets.symmetric(horizontal: 20.w),
                          child: Row(
                            children: [
                              _FilterChipItem(
                                label: 'الكل',
                                isSelected: loaded.selectedCategoryId == null,
                                onTap: () => context
                                    .read<CraftsmenCubit>()
                                    .selectCategory(null),
                              ),
                              for (final cat in loaded.categories) ...[
                                SizedBox(width: 8.w),
                                _FilterChipItem(
                                  label: cat.name,
                                  isSelected:
                                      loaded.selectedCategoryId ==
                                      int.tryParse(cat.id),
                                  onTap: () => context
                                      .read<CraftsmenCubit>()
                                      .selectCategory(int.tryParse(cat.id)),
                                ),
                              ],
                            ],
                          ),
                        ),
                        SizedBox(height: 16.h),
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 20.w),
                          child: Text(
                            'كل الحرفيين (${loaded.filteredWorkers.length})',
                            style: TextStyle(
                              fontSize: 16.sp,
                              fontWeight: FontWeight.bold,
                              color: AppColors.maroon,
                            ),
                          ),
                        ),
                        SizedBox(height: 10.h),
                        Expanded(
                          child: loaded.filteredWorkers.isEmpty
                              ? const AppEmptyView(
                                  title: 'لا توجد نتائج مطابقة',
                                  subtitle: 'جرب البحث بكلمة أو قسم آخر',
                                  icon: Icons.search_off_rounded,
                                )
                              : ListView.separated(
                                  padding: EdgeInsets.fromLTRB(
                                    20.w,
                                    0,
                                    20.w,
                                    20.h,
                                  ),
                                  itemCount: loaded.filteredWorkers.length,
                                  separatorBuilder: (_, _) =>
                                      SizedBox(height: 12.h),
                                  itemBuilder: (context, index) {
                                    final worker =
                                        loaded.filteredWorkers[index];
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
                        ),
                      ],
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _FilterChipItem extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _FilterChipItem({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20.r),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.maroon : AppColors.creamChip,
          borderRadius: BorderRadius.circular(20.r),
          border: Border.all(
            color: isSelected ? AppColors.maroon : AppColors.cardBorder,
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 13.sp,
            fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
            color: isSelected ? AppColors.white : AppColors.textPrimary,
          ),
        ),
      ),
    );
  }
}
