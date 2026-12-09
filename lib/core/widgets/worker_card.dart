import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:san_aa/core/constants/app_assets.dart';
import 'package:san_aa/core/constants/app_colors.dart';

class WorkerCard extends StatelessWidget {
  final String name;
  final String job;
  final String? avatarPath;
  final double rating;
  final int reviewsCount;
  final int? completedJobsCount;
  final VoidCallback? onTap;

  const WorkerCard({
    super.key,
    required this.name,
    required this.job,
    this.avatarPath,
    required this.rating,
    this.reviewsCount = 0,
    this.completedJobsCount,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final resolvedAvatar = AppAssets.resolveWorkerAvatar(avatarPath);
    final statsText = reviewsCount > 0
        ? '$reviewsCount تقييم'
        : '${completedJobsCount != null && completedJobsCount! > 0 ? completedJobsCount : 20}+ عميل';

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14.r),
      child: Container(
        padding: EdgeInsets.all(12.r),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(14.r),
          border: Border.all(color: AppColors.cardBorder),
        ),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(12.r),
              child: Image.asset(
                resolvedAvatar,
                width: 64.r,
                height: 64.r,
                fit: BoxFit.cover,
              ),
            ),
            SizedBox(width: 12.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 15.sp,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  SizedBox(height: 4.h),
                  Text(
                    job,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 13.sp,
                      color: AppColors.textSecondary,
                    ),
                  ),
                  SizedBox(height: 6.h),
                  Row(
                    children: [
                      Icon(
                        Icons.star_rounded,
                        color: AppColors.goldAccent,
                        size: 16.r,
                      ),
                      SizedBox(width: 4.w),
                      Text(
                        rating.toStringAsFixed(1),
                        style: TextStyle(
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w600,
                          color: AppColors.textPrimary,
                        ),
                      ),
                      SizedBox(width: 6.w),
                      Text(
                        '• $statsText',
                        style: TextStyle(
                          fontSize: 12.sp,
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Icon(
              Icons.chevron_right_rounded,
              color: AppColors.textSecondary,
              size: 20.r,
            ),
          ],
        ),
      ),
    );
  }
}
