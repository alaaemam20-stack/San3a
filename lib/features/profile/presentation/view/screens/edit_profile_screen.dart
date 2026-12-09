import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:san_aa/core/constants/app_assets.dart';
import 'package:san_aa/core/constants/app_colors.dart';
import 'package:san_aa/core/widgets/app_back_header.dart';
import 'package:san_aa/core/widgets/custom_button.dart';
import 'package:san_aa/core/widgets/custom_text_form_field.dart';
import 'package:san_aa/features/profile/presentation/view_model/profile_cubit.dart';
import 'package:san_aa/features/profile/presentation/view_model/profile_state.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameController;
  late final TextEditingController _phoneController;
  late final TextEditingController _emailController;
  late final TextEditingController _addressController;

  @override
  void initState() {
    super.initState();
    final state = context.read<ProfileCubit>().state;
    final profile = state is ProfileLoaded ? state.profile : null;
    _nameController = TextEditingController(text: profile?.fullName ?? '');
    _phoneController = TextEditingController(text: profile?.phone ?? '');
    _emailController = TextEditingController(text: profile?.email ?? '');
    _addressController = TextEditingController(text: profile?.address ?? '');
  }

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _emailController.dispose();
    _addressController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: AppColors.background,
        body: SafeArea(
          child: BlocConsumer<ProfileCubit, ProfileState>(
            listener: (context, state) {
              if (state is ProfileUpdated) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('تم حفظ التعديلات بنجاح'),
                    backgroundColor: AppColors.success,
                  ),
                );
                Navigator.pop(context);
              } else if (state is ProfileError) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(state.message),
                    backgroundColor: AppColors.error,
                  ),
                );
              }
            },
            builder: (context, state) {
              final isSaving = state is ProfileLoaded && state.isSaving;

              return Column(
                children: [
                  const AppBackHeader(title: 'تعديل الملف الشخصي'),
                  Expanded(
                    child: SingleChildScrollView(
                      padding: EdgeInsets.symmetric(
                        horizontal: 20.w,
                        vertical: 10.h,
                      ),
                      child: Form(
                        key: _formKey,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Container(
                              padding: EdgeInsets.symmetric(vertical: 18.h),
                              decoration: BoxDecoration(
                                color: AppColors.creamSurface,
                                borderRadius: BorderRadius.circular(16.r),
                                border: Border.all(color: AppColors.cardBorder),
                              ),
                              child: Column(
                                children: [
                                  CircleAvatar(
                                    radius: 42.r,
                                    backgroundImage: const AssetImage(
                                      AppAssets.personalProfile,
                                    ),
                                    backgroundColor: AppColors.surface,
                                  ),
                                  SizedBox(height: 10.h),
                                  OutlinedButton(
                                    onPressed: () {
                                      ScaffoldMessenger.of(context)
                                          .showSnackBar(
                                            const SnackBar(
                                              content: Text(
                                                'رفع الصور غير مفعّل حالياً في Firebase Storage',
                                              ),
                                            ),
                                          );
                                    },
                                    style: OutlinedButton.styleFrom(
                                      backgroundColor: AppColors.surface,
                                      minimumSize: Size(130.w, 36.h),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(
                                          20.r,
                                        ),
                                      ),
                                    ),
                                    child: Text(
                                      'تغيير الصورة',
                                      style: TextStyle(
                                        fontSize: 12.sp,
                                        fontWeight: FontWeight.w600,
                                        color: AppColors.maroon,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(height: 18.h),
                            _buildFieldLabel('الاسم الكامل'),
                            SizedBox(height: 6.h),
                            CustomTextFormField(
                              controller: _nameController,
                              hintText: 'أدخل اسمك الكامل',
                              validator: (val) {
                                if (val == null || val.trim().isEmpty) {
                                  return 'من فضلك أدخل الاسم الكامل';
                                }
                                return null;
                              },
                            ),
                            SizedBox(height: 14.h),
                            _buildFieldLabel('رقم الهاتف'),
                            SizedBox(height: 6.h),
                            CustomTextFormField(
                              controller: _phoneController,
                              hintText: 'أدخل رقم الهاتف',
                              keyboardType: TextInputType.phone,
                            ),
                            SizedBox(height: 14.h),
                            _buildFieldLabel('البريد الإلكتروني'),
                            SizedBox(height: 6.h),
                            CustomTextFormField(
                              controller: _emailController,
                              readOnly: true,
                              enabled: false,
                            ),
                            SizedBox(height: 14.h),
                            _buildFieldLabel('الموقع'),
                            SizedBox(height: 6.h),
                            CustomTextFormField(
                              controller: _addressController,
                              hintText: 'أدخل الموقع',
                              action: TextInputAction.done,
                            ),
                            SizedBox(height: 24.h),
                            CustomButton(
                              text: 'حفظ التعديلات',
                              isLoading: isSaving,
                              backgroundColor: AppColors.goldAccent,
                              textColor: AppColors.maroon,
                              onPressed: () {
                                if (_formKey.currentState!.validate()) {
                                  context.read<ProfileCubit>().updateProfile(
                                    fullName: _nameController.text.trim(),
                                    phone: _phoneController.text.trim(),
                                    address: _addressController.text.trim(),
                                  );
                                }
                              },
                            ),
                            SizedBox(height: 10.h),
                            TextButton(
                              onPressed: isSaving
                                  ? null
                                  : () => Navigator.pop(context),
                              child: Text(
                                'إلغاء',
                                style: TextStyle(
                                  fontSize: 14.sp,
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.maroon,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildFieldLabel(String label) {
    return Text(
      label,
      style: TextStyle(
        fontSize: 13.sp,
        fontWeight: FontWeight.w600,
        color: AppColors.textPrimary,
      ),
    );
  }
}
