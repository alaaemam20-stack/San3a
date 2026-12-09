import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:san_aa/core/constants/app_colors.dart';

class ServiceCategoryTile extends StatelessWidget {
  final String name;
  final String iconKey;
  final VoidCallback? onTap;
  final double? width;

  const ServiceCategoryTile({
    super.key,
    required this.name,
    required this.iconKey,
    this.onTap,
    this.width,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14.r),
      child: Container(
        width: width,
        padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 14.h),
        decoration: BoxDecoration(
          color: AppColors.creamSurface,
          borderRadius: BorderRadius.circular(14.r),
          border: Border.all(color: AppColors.cardBorder),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              resolveCategoryIcon(iconKey),
              size: 28.r,
              color: AppColors.maroon,
            ),
            SizedBox(height: 8.h),
            Text(
              name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 13.sp,
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary,
              ),
            ),
          ],
        ),
      ),
    );
  }

  static IconData resolveCategoryIcon(String iconKey) {
    switch (iconKey.toLowerCase().trim()) {
      case 'zap':
        return Icons.electrical_services_outlined;
      case 'wrench':
        return Icons.plumbing_outlined;
      case 'paint-roller':
        return Icons.format_paint_outlined;
      case 'hammer':
        return Icons.carpenter_outlined;
      default:
        return Icons.handyman_outlined;
    }
  }
}
