import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:san_aa/core/constants/app_assets.dart';
import 'package:san_aa/core/constants/app_colors.dart';
import 'package:san_aa/core/routes/app_router.dart';
import 'package:san_aa/core/widgets/app_back_header.dart';
import 'package:san_aa/core/widgets/app_state_views.dart';
import 'package:san_aa/features/notifications/domain/entity/notification_entity.dart';
import 'package:san_aa/features/notifications/presentation/view/widgets/booking_accepted_dialog.dart';
import 'package:san_aa/features/notifications/presentation/view/widgets/rate_service_dialog.dart';
import 'package:san_aa/features/notifications/presentation/view_model/notifications_cubit.dart';
import 'package:san_aa/features/notifications/presentation/view_model/notifications_state.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: AppColors.background,
        body: SafeArea(
          child: BlocConsumer<NotificationsCubit, NotificationsState>(
            listener: (context, state) {
              if (state is NotificationsReviewSubmitted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('شكراً لك! تم إرسال تقييمك بنجاح'),
                    backgroundColor: AppColors.success,
                  ),
                );
              } else if (state is NotificationsError) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(state.message),
                    backgroundColor: AppColors.error,
                  ),
                );
              }
            },
            buildWhen: (_, current) => current is! NotificationsReviewSubmitted,
            builder: (context, state) {
              final unreadCount = state is NotificationsLoaded
                  ? state.unreadCount
                  : 0;

              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AppBackHeader(
                    title: 'الإشعارات',
                    trailing: TextButton(
                      onPressed: unreadCount > 0
                          ? () => context
                                .read<NotificationsCubit>()
                                .markAllAsRead()
                          : null,
                      child: Text(
                        'تحديد الكل كمقروء',
                        style: TextStyle(
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w600,
                          color: unreadCount > 0
                              ? AppColors.maroon
                              : AppColors.hint,
                        ),
                      ),
                    ),
                  ),
                  if (unreadCount > 0)
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 20.w),
                      child: Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 12.w,
                          vertical: 5.h,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.pendingBg,
                          borderRadius: BorderRadius.circular(20.r),
                        ),
                        child: Text(
                          unreadCount == 1
                              ? 'إشعار جديد'
                              : '$unreadCount إشعارات جديدة',
                          style: TextStyle(
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w600,
                            color: AppColors.primary,
                          ),
                        ),
                      ),
                    ),
                  SizedBox(height: 12.h),
                  Expanded(child: _buildBody(context, state)),
                ],
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildBody(BuildContext context, NotificationsState state) {
    if (state is NotificationsLoading || state is NotificationsInitial) {
      return const AppLoadingView();
    }

    if (state is NotificationsError) {
      return AppErrorView(
        message: state.message,
        onRetry: () => context.read<NotificationsCubit>().loadNotifications(),
      );
    }

    final loaded = state as NotificationsLoaded;
    if (loaded.notifications.isEmpty) {
      return const AppEmptyView(
        title: 'لا توجد إشعارات حالياً',
        icon: Icons.notifications_none_rounded,
      );
    }

    return RefreshIndicator(
      color: AppColors.maroon,
      onRefresh: () => context.read<NotificationsCubit>().loadNotifications(),
      child: ListView.separated(
        padding: EdgeInsets.fromLTRB(20.w, 0, 20.w, 20.h),
        itemCount: loaded.notifications.length,
        separatorBuilder: (_, _) => SizedBox(height: 10.h),
        itemBuilder: (context, index) {
          final item = loaded.notifications[index];
          return _NotificationCard(
            notification: item,
            onTap: () => _handleNotificationTap(context, item),
          );
        },
      ),
    );
  }

  void _handleNotificationTap(BuildContext context, NotificationEntity item) {
    context.read<NotificationsCubit>().markAsRead(item.id);

    if (item.type == 'bookingAccepted') {
      showDialog<void>(
        context: context,
        builder: (_) => BookingAcceptedDialog(notification: item),
      );
    } else if (item.type == 'workCompleted') {
      showDialog<void>(
        context: context,
        builder: (_) => RateServiceDialog(
          workerName: item.workerName,
          onSubmit: (rating, comment) {
            context.read<NotificationsCubit>().submitReview(
              bookingId: item.bookingId,
              workerId: item.workerId,
              rating: rating,
              comment: comment,
            );
          },
        ),
      );
    } else {
      Navigator.pushNamedAndRemoveUntil(
        context,
        AppRouter.appSection,
        (route) => false,
        arguments: 2,
      );
    }
  }
}

class _NotificationCard extends StatelessWidget {
  final NotificationEntity notification;
  final VoidCallback onTap;

  const _NotificationCard({required this.notification, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14.r),
      child: Container(
        padding: EdgeInsets.all(14.r),
        decoration: BoxDecoration(
          color: notification.isRead
              ? AppColors.surface
              : AppColors.creamSurface,
          borderRadius: BorderRadius.circular(14.r),
          border: Border.all(color: AppColors.cardBorder),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(10.r),
              child: Image.asset(
                AppAssets.resolveWorkerAvatar(notification.workerAvatar),
                width: 44.r,
                height: 44.r,
                fit: BoxFit.cover,
              ),
            ),
            SizedBox(width: 12.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          notification.title,
                          style: TextStyle(
                            fontSize: 14.sp,
                            fontWeight: FontWeight.bold,
                            color: AppColors.maroon,
                          ),
                        ),
                      ),
                      if (!notification.isRead)
                        Container(
                          width: 8.r,
                          height: 8.r,
                          decoration: const BoxDecoration(
                            color: AppColors.primary,
                            shape: BoxShape.circle,
                          ),
                        ),
                    ],
                  ),
                  SizedBox(height: 4.h),
                  Text(
                    notification.message,
                    style: TextStyle(
                      fontSize: 12.sp,
                      color: AppColors.textSecondary,
                      height: 1.4,
                    ),
                  ),
                  if (notification.appointmentText.isNotEmpty) ...[
                    SizedBox(height: 6.h),
                    Text(
                      notification.appointmentText,
                      style: TextStyle(
                        fontSize: 11.sp,
                        fontWeight: FontWeight.w600,
                        color: AppColors.textPrimary,
                      ),
                    ),
                  ],
                  if (notification.actionLabel.isNotEmpty) ...[
                    SizedBox(height: 8.h),
                    Text(
                      '${notification.actionLabel} ›',
                      style: TextStyle(
                        fontSize: 12.sp,
                        fontWeight: FontWeight.bold,
                        color: AppColors.maroon,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
