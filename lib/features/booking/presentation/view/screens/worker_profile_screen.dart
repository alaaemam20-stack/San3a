import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:san_aa/core/constants/app_assets.dart';
import 'package:san_aa/core/constants/app_colors.dart';
import 'package:san_aa/core/routes/app_router.dart';
import 'package:san_aa/core/widgets/app_back_header.dart';
import 'package:san_aa/core/widgets/app_state_views.dart';
import 'package:san_aa/core/widgets/custom_button.dart';
import 'package:san_aa/features/booking/presentation/view/widgets/booking_sent_dialog.dart';
import 'package:san_aa/features/booking/presentation/view_model/worker_profile_cubit.dart';
import 'package:san_aa/features/booking/presentation/view_model/worker_profile_state.dart';
import 'package:san_aa/features/home/domain/entity/worker_entity.dart';

class WorkerProfileScreen extends StatelessWidget {
  final WorkerEntity worker;

  const WorkerProfileScreen({super.key, required this.worker});

  @override
  Widget build(BuildContext context) {
    final workerId = int.tryParse(worker.id) ?? 0;

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: AppColors.background,
        body: SafeArea(
          child: Column(
            children: [
              const AppBackHeader(title: 'ملف الحرفي'),
              Expanded(
                child: BlocConsumer<WorkerProfileCubit, WorkerProfileState>(
                  listener: (context, state) {
                    if (state is WorkerProfileBookingSuccess) {
                      showDialog<void>(
                        context: context,
                        barrierDismissible: true,
                        builder: (_) => BookingSentDialog(
                          booking: state.booking,
                          appointmentText: state.appointmentText,
                          onViewOrders: () {
                            Navigator.pushNamedAndRemoveUntil(
                              context,
                              AppRouter.appSection,
                              (route) => false,
                              arguments: 2,
                            );
                          },
                        ),
                      );
                    } else if (state is WorkerProfileError) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(state.message),
                          backgroundColor: AppColors.error,
                        ),
                      );
                    }
                  },
                  buildWhen: (_, current) =>
                      current is WorkerProfileLoading ||
                      current is WorkerProfileInitial ||
                      current is WorkerProfileLoaded ||
                      current is WorkerProfileError,
                  builder: (context, state) {
                    if (state is WorkerProfileLoading ||
                        state is WorkerProfileInitial) {
                      return const AppLoadingView();
                    }

                    if (state is WorkerProfileError) {
                      return AppErrorView(
                        message: state.message,
                        onRetry: () => context
                            .read<WorkerProfileCubit>()
                            .loadAvailability(workerId),
                      );
                    }

                    final loaded = state as WorkerProfileLoaded;
                    final timeSlots =
                        loaded.availability?.timeSlots ?? const <String>[];
                    final isAvailable =
                        loaded.availability?.isAvailable ?? true;

                    return Column(
                      children: [
                        Expanded(
                          child: SingleChildScrollView(
                            padding: EdgeInsets.symmetric(
                              horizontal: 20.w,
                              vertical: 8.h,
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                _WorkerProfileHeader(worker: worker),
                                SizedBox(height: 22.h),
                                Text(
                                  'المواعيد المتاحة',
                                  style: TextStyle(
                                    fontSize: 16.sp,
                                    fontWeight: FontWeight.bold,
                                    color: AppColors.maroon,
                                  ),
                                ),
                                SizedBox(height: 12.h),
                                if (!isAvailable ||
                                    loaded.availableDates.isEmpty ||
                                    timeSlots.isEmpty)
                                  const AppEmptyView(
                                    title: 'لا توجد مواعيد متاحة حالياً',
                                    icon: Icons.event_busy_outlined,
                                  )
                                else ...[
                                  SingleChildScrollView(
                                    scrollDirection: Axis.horizontal,
                                    child: Row(
                                      children: [
                                        for (
                                          int i = 0;
                                          i < loaded.availableDates.length;
                                          i++
                                        ) ...[
                                          if (i > 0) SizedBox(width: 10.w),
                                          _DatePill(
                                            date: loaded.availableDates[i],
                                            isSelected:
                                                i == loaded.selectedDateIndex,
                                            onTap: () => context
                                                .read<WorkerProfileCubit>()
                                                .selectDate(i),
                                          ),
                                        ],
                                      ],
                                    ),
                                  ),
                                  SizedBox(height: 20.h),
                                  Text(
                                    'اختر توقيتًا',
                                    style: TextStyle(
                                      fontSize: 16.sp,
                                      fontWeight: FontWeight.bold,
                                      color: AppColors.maroon,
                                    ),
                                  ),
                                  SizedBox(height: 12.h),
                                  Container(
                                    padding: EdgeInsets.all(14.r),
                                    decoration: BoxDecoration(
                                      color: AppColors.creamSurface,
                                      borderRadius: BorderRadius.circular(16.r),
                                      border: Border.all(
                                        color: AppColors.cardBorder,
                                      ),
                                    ),
                                    child: GridView.builder(
                                      shrinkWrap: true,
                                      physics:
                                          const NeverScrollableScrollPhysics(),
                                      itemCount: timeSlots.length,
                                      gridDelegate:
                                          SliverGridDelegateWithFixedCrossAxisCount(
                                            crossAxisCount: 3,
                                            crossAxisSpacing: 10.w,
                                            mainAxisSpacing: 10.h,
                                            childAspectRatio: 2.3,
                                          ),
                                      itemBuilder: (context, index) {
                                        final selected =
                                            index == loaded.selectedTimeIndex;
                                        return InkWell(
                                          onTap: () => context
                                              .read<WorkerProfileCubit>()
                                              .selectTime(index),
                                          borderRadius: BorderRadius.circular(
                                            10.r,
                                          ),
                                          child: Container(
                                            alignment: Alignment.center,
                                            decoration: BoxDecoration(
                                              color: selected
                                                  ? AppColors.maroon
                                                  : AppColors.surface,
                                              borderRadius:
                                                  BorderRadius.circular(10.r),
                                              border: Border.all(
                                                color: selected
                                                    ? AppColors.maroon
                                                    : AppColors.cardBorder,
                                              ),
                                            ),
                                            child: Text(
                                              timeSlots[index],
                                              style: TextStyle(
                                                fontSize: 12.sp,
                                                fontWeight: FontWeight.w600,
                                                color: selected
                                                    ? AppColors.white
                                                    : AppColors.textPrimary,
                                              ),
                                            ),
                                          ),
                                        );
                                      },
                                    ),
                                  ),
                                ],
                              ],
                            ),
                          ),
                        ),
                        Padding(
                          padding: EdgeInsets.fromLTRB(20.w, 8.h, 20.w, 16.h),
                          child: CustomButton(
                            text: 'احجز الصنايعي',
                            isLoading: loaded.isSubmitting,
                            backgroundColor: AppColors.maroon,
                            textColor: AppColors.white,
                            onPressed:
                                (!isAvailable ||
                                    loaded.availableDates.isEmpty ||
                                    timeSlots.isEmpty)
                                ? null
                                : () => context
                                      .read<WorkerProfileCubit>()
                                      .submitBooking(worker),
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

class _WorkerProfileHeader extends StatelessWidget {
  final WorkerEntity worker;

  const _WorkerProfileHeader({required this.worker});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Stack(
          clipBehavior: Clip.none,
          children: [
            CircleAvatar(
              radius: 48.r,
              backgroundImage: AssetImage(
                AppAssets.resolveWorkerAvatar(worker.avatar),
              ),
              backgroundColor: AppColors.creamSurface,
            ),
            if (worker.isVerified)
              Positioned(
                bottom: 2,
                right: 2,
                child: Container(
                  padding: EdgeInsets.all(4.r),
                  decoration: const BoxDecoration(
                    color: AppColors.maroon,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.verified_rounded,
                    color: AppColors.goldAccent,
                    size: 16.r,
                  ),
                ),
              ),
          ],
        ),
        SizedBox(height: 12.h),
        Text(
          worker.name,
          style: TextStyle(
            fontSize: 19.sp,
            fontWeight: FontWeight.bold,
            color: AppColors.maroon,
          ),
        ),
        SizedBox(height: 4.h),
        Text(
          worker.job,
          style: TextStyle(fontSize: 14.sp, color: AppColors.textSecondary),
        ),
        SizedBox(height: 8.h),
        Wrap(
          alignment: WrapAlignment.center,
          spacing: 12.w,
          runSpacing: 6.h,
          children: [
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.star_rounded,
                  color: AppColors.goldAccent,
                  size: 18.r,
                ),
                SizedBox(width: 4.w),
                Text(
                  worker.rate.toStringAsFixed(1),
                  style: TextStyle(
                    fontSize: 13.sp,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textPrimary,
                  ),
                ),
              ],
            ),
            Text(
              '• ${worker.price} ج.م',
              style: TextStyle(
                fontSize: 13.sp,
                fontWeight: FontWeight.w600,
                color: AppColors.maroon,
              ),
            ),
            Text(
              '• ${worker.address}',
              style: TextStyle(fontSize: 12.sp, color: AppColors.textSecondary),
            ),
          ],
        ),
        if (worker.mission.isNotEmpty) ...[
          SizedBox(height: 10.h),
          Text(
            worker.mission,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 13.sp,
              color: AppColors.textSecondary,
              height: 1.5,
            ),
          ),
        ],
      ],
    );
  }
}

class _DatePill extends StatelessWidget {
  final DateTime date;
  final bool isSelected;
  final VoidCallback onTap;

  const _DatePill({
    required this.date,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14.r),
      child: Container(
        width: 62.w,
        padding: EdgeInsets.symmetric(vertical: 10.h, horizontal: 6.w),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.maroon : AppColors.creamSurface,
          borderRadius: BorderRadius.circular(14.r),
          border: Border.all(
            color: isSelected ? AppColors.maroon : AppColors.cardBorder,
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              WorkerProfileCubit.arabicShortWeekday(date.weekday),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 11.sp,
                fontWeight: FontWeight.w600,
                color: isSelected ? AppColors.white : AppColors.textSecondary,
              ),
            ),
            SizedBox(height: 8.h),
            Container(
              width: 30.r,
              height: 30.r,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: isSelected ? AppColors.white : Colors.transparent,
                shape: BoxShape.circle,
              ),
              child: Text(
                '${date.day}',
                style: TextStyle(
                  fontSize: 13.sp,
                  fontWeight: FontWeight.bold,
                  color: isSelected ? AppColors.maroon : AppColors.textPrimary,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
