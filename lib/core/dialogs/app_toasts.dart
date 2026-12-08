
import 'package:flutter/material.dart';
import 'package:san_aa/core/constants/app_colors.dart';
import 'package:toastification/toastification.dart';

abstract class AppToast {
  AppToast._();

  static void showToast({
    required BuildContext context,
    required String title,
    required String description,
    required ToastificationType type,
  }) {
    final Color color = switch (type) {
  ToastificationType.success => AppColors.success,
  ToastificationType.error => AppColors.error,
  ToastificationType.warning => AppColors.warning,
  ToastificationType.info => AppColors.primary,
  _ => AppColors.primary,
};

    toastification.show(
      context: context,
      type: type,
      title: Text(
        title,
        style: const TextStyle(
          fontSize: 15,
          fontWeight: FontWeight.bold,
          color: AppColors.textPrimary,
        ),
      ),
      description: Text(
        description,
        style: const TextStyle(
          fontSize: 13,
          color: AppColors.textSecondary,
        ),
      ),
      primaryColor: color,
      backgroundColor: AppColors.surface,
      foregroundColor: AppColors.textPrimary,
      autoCloseDuration: const Duration(seconds: 3),
      showProgressBar: true,
      progressBarTheme: ProgressIndicatorThemeData(
        color: color,
      ),
      borderRadius: BorderRadius.circular(12),
    );
  }
}
