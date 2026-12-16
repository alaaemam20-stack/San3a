import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:san_aa/core/constants/app_assets.dart';
import 'package:san_aa/core/constants/app_colors.dart';
import 'package:san_aa/core/routes/app_router.dart';
import 'package:san_aa/core/widgets/custom_button.dart';
import 'package:san_aa/core/widgets/custom_text_form_field.dart';
import 'package:san_aa/features/auth/peresentation/view_model/auth_cubit.dart';
import 'package:san_aa/features/auth/peresentation/view_model/auth_states.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  String? _sentEmail;

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: AppColors.background,
        body: SafeArea(
          child: BlocConsumer<AuthCubit, AuthState>(
            listener: (context, state) {
              if (state is AuthPasswordResetSent) {
                setState(() {
                  _sentEmail = state.email;
                });
              } else if (state is AuthError) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(state.message),
                    backgroundColor: AppColors.error,
                  ),
                );
              }
            },
            builder: (context, state) {
              return SingleChildScrollView(
                padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 12.h),
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 480),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Align(
                          alignment: AlignmentDirectional.centerStart,
                          child: IconButton(
                            onPressed: () => Navigator.maybePop(context),
                            icon: Icon(
                              Icons.chevron_left_rounded,
                              color: AppColors.maroon,
                              size: 28.r,
                            ),
                          ),
                        ),
                        SizedBox(height: 8.h),
                        Center(
                          child: Image.asset(
                            AppAssets.logo,
                            height: 90.h,
                            fit: BoxFit.contain,
                          ),
                        ),
                        SizedBox(height: 16.h),
                        Text(
                          'إعادة تعيين كلمة المرور',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 22.sp,
                            fontWeight: FontWeight.bold,
                            color: AppColors.textPrimary,
                          ),
                        ),
                        SizedBox(height: 8.h),
                        Text(
                          'أدخل بريدك الإلكتروني وسنرسل لك رابطاً لإعادة تعيين كلمة المرور.',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 13.sp,
                            color: AppColors.textSecondary,
                            height: 1.5,
                          ),
                        ),
                        SizedBox(height: 28.h),
                        if (_sentEmail != null) ...[
                          Container(
                            padding: EdgeInsets.all(18.r),
                            decoration: BoxDecoration(
                              color: AppColors.creamSurface,
                              borderRadius: BorderRadius.circular(16.r),
                              border: Border.all(color: AppColors.cardBorder),
                            ),
                            child: Column(
                              children: [
                                Container(
                                  width: 54.r,
                                  height: 54.r,
                                  decoration: BoxDecoration(
                                    color: AppColors.successBg,
                                    shape: BoxShape.circle,
                                  ),
                                  child: Icon(
                                    Icons.mark_email_read_outlined,
                                    color: AppColors.success,
                                    size: 28.r,
                                  ),
                                ),
                                SizedBox(height: 12.h),
                                Text(
                                  'تم إرسال الرابط بنجاح!',
                                  style: TextStyle(
                                    fontSize: 16.sp,
                                    fontWeight: FontWeight.bold,
                                    color: AppColors.maroon,
                                  ),
                                ),
                                SizedBox(height: 6.h),
                                Text(
                                  'تحقق من بريدك ($_sentEmail) واتبع الرابط لتعيين كلمة مرور جديدة.',
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    fontSize: 13.sp,
                                    color: AppColors.textSecondary,
                                    height: 1.5,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          SizedBox(height: 24.h),
                          CustomButton(
                            text: 'العودة لتسجيل الدخول',
                            backgroundColor: AppColors.secondary,
                            textColor: Colors.white,
                            height: 55.h,
                            onPressed: () {
                              Navigator.pushNamedAndRemoveUntil(
                                context,
                                AppRouter.login,
                                (route) => false,
                              );
                            },
                          ),
                        ] else ...[
                          Form(
                            key: _formKey,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'البريد الإلكتروني',
                                  style: TextStyle(
                                    fontSize: 14.sp,
                                    fontWeight: FontWeight.w600,
                                    color: AppColors.textPrimary,
                                  ),
                                ),
                                SizedBox(height: 8.h),
                                CustomTextFormField(
                                  controller: _emailController,
                                  hintText: 'example@gmail.com',
                                  keyboardType: TextInputType.emailAddress,
                                  action: TextInputAction.done,
                                  fillColor: AppColors.inputFill,
                                  borderRadius: BorderRadius.circular(10.r),
                                  validator: (value) {
                                    if (value == null || value.trim().isEmpty) {
                                      return 'من فضلك أدخل البريد الإلكتروني';
                                    }
                                    if (!value.contains('@') ||
                                        !value.contains('.')) {
                                      return 'البريد الإلكتروني غير صحيح';
                                    }
                                    return null;
                                  },
                                ),
                                SizedBox(height: 28.h),
                                CustomButton(
                                  text: 'إرسال رابط إعادة التعيين',
                                  isLoading: state is AuthLoading,
                                  backgroundColor: AppColors.secondary,
                                  textColor: Colors.white,
                                  height: 55.h,
                                  onPressed: () {
                                    if (_formKey.currentState!.validate()) {
                                      context.read<AuthCubit>().resetPassword(
                                        email: _emailController.text.trim(),
                                      );
                                    }
                                  },
                                ),
                              ],
                            ),
                          ),
                        ],
                        SizedBox(height: 20.h),
                        Wrap(
                          alignment: WrapAlignment.center,
                          crossAxisAlignment: WrapCrossAlignment.center,
                          children: [
                            Text(
                              'تذكرت كلمة المرور؟ ',
                              style: TextStyle(fontSize: 14.sp),
                            ),
                            TextButton(
                              onPressed: () {
                                Navigator.pushNamedAndRemoveUntil(
                                  context,
                                  AppRouter.login,
                                  (route) => false,
                                );
                              },
                              child: Text(
                                'تسجيل الدخول',
                                style: TextStyle(
                                  color: AppColors.secondary,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14.sp,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
