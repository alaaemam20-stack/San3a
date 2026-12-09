import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:san_aa/core/constants/app_assets.dart';
import 'package:san_aa/core/constants/app_colors.dart';
import 'package:san_aa/core/dialogs/app_dialogs.dart';
import 'package:san_aa/core/routes/app_router.dart';
import 'package:san_aa/core/widgets/app_back_header.dart';
import 'package:san_aa/core/widgets/app_state_views.dart';
import 'package:san_aa/core/widgets/custom_button.dart';
import 'package:san_aa/features/app_section.dart/peresentation/view_model/app_section_cubit.dart';
import 'package:san_aa/features/profile/presentation/view_model/profile_cubit.dart';
import 'package:san_aa/features/profile/presentation/view_model/profile_state.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: BlocConsumer<ProfileCubit, ProfileState>(
        listener: (context, state) {
          if (state is ProfileLoggedOut) {
            Navigator.pushNamedAndRemoveUntil(
              context,
              AppRouter.login,
              (route) => false,
            );
          }
        },
        buildWhen: (_, current) =>
            current is ProfileLoading ||
            current is ProfileInitial ||
            current is ProfileLoaded ||
            current is ProfileError,
        builder: (context, state) {
          return Column(
            children: [
              AppBackHeader(
                title: 'الملف الشخصي',
                onBack: () => context.read<AppSectionCubit>().changeTab(0),
                trailing: IconButton(
                  onPressed: () {
                    AppDialogs.showCustomDialog(
                      context: context,
                      title: 'تسجيل الخروج',
                      content: 'هل أنت متأكد أنك تريد تسجيل الخروج؟',
                      cancelText: 'إلغاء',
                      confirmText: 'خروج',
                      confirmColor: AppColors.error,
                      titleIcon: Icons.logout_rounded,
                      onConfirm: () => context.read<ProfileCubit>().logout(),
                    );
                  },
                  icon: Icon(
                    Icons.logout_rounded,
                    color: AppColors.error,
                    size: 22.r,
                  ),
                ),
              ),
              Expanded(child: _buildBody(context, state)),
            ],
          );
        },
      ),
    );
  }

  Widget _buildBody(BuildContext context, ProfileState state) {
    if (state is ProfileLoading || state is ProfileInitial) {
      return const AppLoadingView();
    }

    if (state is ProfileError) {
      return AppErrorView(
        message: state.message,
        onRetry: () => context.read<ProfileCubit>().loadProfile(),
      );
    }

    final profile = (state as ProfileLoaded).profile;

    return RefreshIndicator(
      color: AppColors.maroon,
      onRefresh: () => context.read<ProfileCubit>().loadProfile(),
      child: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 12.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Center(
              child: CircleAvatar(
                radius: 48.r,
                backgroundImage: const AssetImage(AppAssets.personalProfile),
                backgroundColor: AppColors.creamSurface,
              ),
            ),
            SizedBox(height: 12.h),
            Text(
              profile.fullName.isNotEmpty ? profile.fullName : 'مستخدم صنعة',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 19.sp,
                fontWeight: FontWeight.bold,
                color: AppColors.maroon,
              ),
            ),
            SizedBox(height: 22.h),
            Container(
              padding: EdgeInsets.all(16.r),
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(16.r),
                border: Border.all(color: AppColors.cardBorder),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'البيانات الشخصية',
                    style: TextStyle(
                      fontSize: 15.sp,
                      fontWeight: FontWeight.bold,
                      color: AppColors.maroon,
                    ),
                  ),
                  SizedBox(height: 14.h),
                  _InfoRow(
                    icon: Icons.phone_outlined,
                    label: 'رقم الهاتف',
                    value: profile.phone.isNotEmpty
                        ? profile.phone
                        : 'غير مضاف',
                  ),
                  const Divider(height: 22),
                  _InfoRow(
                    icon: Icons.email_outlined,
                    label: 'البريد الإلكتروني',
                    value: profile.email.isNotEmpty
                        ? profile.email
                        : 'غير مضاف',
                  ),
                  const Divider(height: 22),
                  _InfoRow(
                    icon: Icons.location_on_outlined,
                    label: 'الموقع',
                    value: profile.address.isNotEmpty
                        ? profile.address
                        : 'غير مضاف',
                  ),
                ],
              ),
            ),
            SizedBox(height: 24.h),
            CustomButton(
              text: 'تعديل البيانات',
              backgroundColor: AppColors.goldAccent,
              textColor: AppColors.maroon,
              onPressed: () {
                Navigator.pushNamed(
                  context,
                  AppRouter.editProfile,
                  arguments: context.read<ProfileCubit>(),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _InfoRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 20.r, color: AppColors.primary),
        SizedBox(width: 10.w),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: TextStyle(
                  fontSize: 12.sp,
                  color: AppColors.textSecondary,
                ),
              ),
              SizedBox(height: 2.h),
              Text(
                value,
                style: TextStyle(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textPrimary,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
