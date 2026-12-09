import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:san_aa/core/constants/app_assets.dart';
import 'package:san_aa/core/constants/app_colors.dart';
import 'package:san_aa/core/widgets/app_back_header.dart';
import 'package:san_aa/core/widgets/app_state_views.dart';
import 'package:san_aa/core/widgets/status_badge_pill.dart';
import 'package:san_aa/features/app_section.dart/peresentation/view_model/app_section_cubit.dart';
import 'package:san_aa/features/booking/domain/entity/booking_entity.dart';
import 'package:san_aa/features/orders/presentation/view_model/orders_cubit.dart';
import 'package:san_aa/features/orders/presentation/view_model/orders_state.dart';

class MyOrdersScreen extends StatelessWidget {
  const MyOrdersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        children: [
          AppBackHeader(
            title: 'طلباتي',
            onBack: () => context.read<AppSectionCubit>().changeTab(0),
          ),
          Expanded(
            child: BlocBuilder<OrdersCubit, OrdersState>(
              builder: (context, state) {
                if (state is OrdersLoading || state is OrdersInitial) {
                  return const AppLoadingView();
                }

                if (state is OrdersError) {
                  return AppErrorView(
                    message: state.message,
                    onRetry: () => context.read<OrdersCubit>().loadOrders(),
                  );
                }

                final loaded = state as OrdersLoaded;
                final isCurrentTab = loaded.selectedTab == 0;
                final orders = isCurrentTab
                    ? loaded.currentOrders
                    : loaded.previousOrders;
                final hasPending = loaded.currentOrders.any(
                  (b) => b.status.toLowerCase().trim() == 'pending',
                );

                return Column(
                  children: [
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 20.w),
                      child: Row(
                        children: [
                          Expanded(
                            child: _OrdersTabButton(
                              label: 'الحالية (${loaded.currentOrders.length})',
                              isSelected: isCurrentTab,
                              onTap: () =>
                                  context.read<OrdersCubit>().selectTab(0),
                            ),
                          ),
                          SizedBox(width: 10.w),
                          Expanded(
                            child: _OrdersTabButton(
                              label:
                                  'السابقة (${loaded.previousOrders.length})',
                              isSelected: !isCurrentTab,
                              onTap: () =>
                                  context.read<OrdersCubit>().selectTab(1),
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 16.h),
                    Expanded(
                      child: RefreshIndicator(
                        color: AppColors.maroon,
                        onRefresh: () =>
                            context.read<OrdersCubit>().loadOrders(),
                        child: orders.isEmpty
                            ? ListView(
                                physics: const AlwaysScrollableScrollPhysics(),
                                children: [
                                  SizedBox(height: 80.h),
                                  AppEmptyView(
                                    title: isCurrentTab
                                        ? 'لا توجد طلبات حالية'
                                        : 'لا توجد طلبات سابقة',
                                    subtitle: isCurrentTab
                                        ? 'احجز حرفي من الخدمات وهتظهر طلباتك هنا'
                                        : 'الطلبات المكتملة أو الملغاة هتظهر هنا',
                                    icon: Icons.receipt_long_outlined,
                                  ),
                                ],
                              )
                            : ListView(
                                physics: const AlwaysScrollableScrollPhysics(),
                                padding: EdgeInsets.fromLTRB(
                                  20.w,
                                  0,
                                  20.w,
                                  20.h,
                                ),
                                children: [
                                  for (int i = 0; i < orders.length; i++) ...[
                                    if (i > 0) SizedBox(height: 12.h),
                                    _OrderCard(
                                      booking: orders[i],
                                      isCurrentTab: isCurrentTab,
                                      onDetailsTap: () =>
                                          _showOrderDetails(context, orders[i]),
                                    ),
                                  ],
                                  if (isCurrentTab && hasPending) ...[
                                    SizedBox(height: 14.h),
                                    const _PendingOrderInfoBanner(),
                                  ],
                                ],
                              ),
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _showOrderDetails(
    BuildContext context,
    BookingEntity booking,
  ) async {
    await showModalBottomSheet<void>(
      context: context,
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
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'تفاصيل الطلب #${booking.id}',
                        style: TextStyle(
                          fontSize: 17.sp,
                          fontWeight: FontWeight.bold,
                          color: AppColors.maroon,
                        ),
                      ),
                      StatusBadgePill(status: booking.status),
                    ],
                  ),
                  SizedBox(height: 14.h),
                  _DetailRow(label: 'الخدمة', value: booking.serviceName),
                  _DetailRow(label: 'الحرفي', value: booking.workerName),
                  _DetailRow(label: 'التخصص', value: booking.workerJob),
                  _DetailRow(
                    label: 'الموعد',
                    value: '${booking.date} - ${booking.time}',
                  ),
                  _DetailRow(
                    label: 'التكلفة التقديرية',
                    value: '${booking.price} ج.م',
                  ),
                  SizedBox(height: 10.h),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class _OrdersTabButton extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _OrdersTabButton({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12.r),
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 11.h),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: isSelected ? AppColors.maroon : AppColors.creamChip,
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(
            color: isSelected ? AppColors.maroon : AppColors.cardBorder,
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 13.sp,
            fontWeight: FontWeight.bold,
            color: isSelected ? AppColors.white : AppColors.textPrimary,
          ),
        ),
      ),
    );
  }
}

class _OrderCard extends StatelessWidget {
  final BookingEntity booking;
  final bool isCurrentTab;
  final VoidCallback onDetailsTap;

  const _OrderCard({
    required this.booking,
    required this.isCurrentTab,
    required this.onDetailsTap,
  });

  @override
  Widget build(BuildContext context) {
    final normalizedStatus = booking.status.toLowerCase().trim();
    final footerStatusText = isCurrentTab
        ? '${booking.price} ج.م'
        : normalizedStatus == 'completed'
        ? 'الخدمة مكتملة'
        : 'الطلب مغلق';

    return Container(
      padding: EdgeInsets.all(14.r),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: AppColors.cardBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  booking.serviceName,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 15.sp,
                    fontWeight: FontWeight.bold,
                    color: AppColors.maroon,
                  ),
                ),
              ),
              SizedBox(width: 8.w),
              StatusBadgePill(status: booking.status),
            ],
          ),
          SizedBox(height: 12.h),
          Container(
            padding: EdgeInsets.all(10.r),
            decoration: BoxDecoration(
              color: AppColors.creamSurface,
              borderRadius: BorderRadius.circular(12.r),
            ),
            child: Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(10.r),
                  child: Image.asset(
                    AppAssets.resolveWorkerAvatar(booking.workerAvatar),
                    width: 48.r,
                    height: 48.r,
                    fit: BoxFit.cover,
                  ),
                ),
                SizedBox(width: 10.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        booking.workerName,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 14.sp,
                          fontWeight: FontWeight.bold,
                          color: AppColors.textPrimary,
                        ),
                      ),
                      SizedBox(height: 2.h),
                      Text(
                        booking.workerJob,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 12.sp,
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 10.h),
          Row(
            children: [
              Icon(
                Icons.calendar_today_outlined,
                size: 15.r,
                color: AppColors.textSecondary,
              ),
              SizedBox(width: 6.w),
              Text(
                '${booking.date} - ${booking.time}',
                style: TextStyle(
                  fontSize: 12.sp,
                  color: AppColors.textSecondary,
                ),
              ),
            ],
          ),
          SizedBox(height: 10.h),
          const Divider(height: 1),
          SizedBox(height: 10.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                footerStatusText,
                style: TextStyle(
                  fontSize: 13.sp,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textSecondary,
                ),
              ),
              InkWell(
                onTap: onDetailsTap,
                child: Text(
                  'تفاصيل الطلب',
                  style: TextStyle(
                    fontSize: 13.sp,
                    fontWeight: FontWeight.bold,
                    color: AppColors.maroon,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _PendingOrderInfoBanner extends StatelessWidget {
  const _PendingOrderInfoBanner();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(14.r),
      decoration: BoxDecoration(
        color: AppColors.creamSurface,
        borderRadius: BorderRadius.circular(14.r),
        border: Border.all(color: AppColors.cardBorder),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.access_time_rounded, color: AppColors.primary, size: 22.r),
          SizedBox(width: 10.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'طلبك لسه في انتظار قبول الفني',
                  style: TextStyle(
                    fontSize: 13.sp,
                    fontWeight: FontWeight.bold,
                    color: AppColors.maroon,
                  ),
                ),
                SizedBox(height: 4.h),
                Text(
                  'هتوصلك رسالة أول ما الفني يقبل طلبك، خلال ٢٤ ساعة من دلوقتي.',
                  style: TextStyle(
                    fontSize: 12.sp,
                    color: AppColors.textSecondary,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  final String label;
  final String value;

  const _DetailRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 5.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(fontSize: 13.sp, color: AppColors.textSecondary),
          ),
          Text(
            value,
            style: TextStyle(
              fontSize: 13.sp,
              fontWeight: FontWeight.w600,
              color: AppColors.textPrimary,
            ),
          ),
        ],
      ),
    );
  }
}
