import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:san_aa/core/constants/app_colors.dart';

class StatusBadgePill extends StatelessWidget {
  final String status;

  const StatusBadgePill({super.key, required this.status});

  @override
  Widget build(BuildContext context) {
    final config = _resolveConfig(status);

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
      decoration: BoxDecoration(
        color: config.backgroundColor,
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: Text(
        config.label,
        style: TextStyle(
          fontSize: 11.sp,
          fontWeight: FontWeight.w600,
          color: config.textColor,
        ),
      ),
    );
  }

  _StatusBadgeConfig _resolveConfig(String rawStatus) {
    switch (rawStatus.toLowerCase().trim()) {
      case 'pending':
        return const _StatusBadgeConfig(
          label: 'في انتظار القبول',
          backgroundColor: AppColors.pendingBg,
          textColor: AppColors.primary,
        );
      case 'accepted':
      case 'confirmed':
        return const _StatusBadgeConfig(
          label: 'تم القبول',
          backgroundColor: AppColors.successBg,
          textColor: AppColors.success,
        );
      case 'completed':
        return const _StatusBadgeConfig(
          label: 'مكتمل',
          backgroundColor: AppColors.successBg,
          textColor: AppColors.success,
        );
      case 'cancelled':
      case 'canceled':
        return const _StatusBadgeConfig(
          label: 'ملغي',
          backgroundColor: AppColors.cancelledBg,
          textColor: AppColors.error,
        );
      default:
        return _StatusBadgeConfig(
          label: rawStatus,
          backgroundColor: AppColors.creamChip,
          textColor: AppColors.textSecondary,
        );
    }
  }
}

class _StatusBadgeConfig {
  final String label;
  final Color backgroundColor;
  final Color textColor;

  const _StatusBadgeConfig({
    required this.label,
    required this.backgroundColor,
    required this.textColor,
  });
}
