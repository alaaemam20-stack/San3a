import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:san_aa/core/constants/app_colors.dart';
import 'package:san_aa/core/routes/app_router.dart';
import 'package:san_aa/core/widgets/custom_button.dart';
import 'package:san_aa/core/widgets/custom_text_form_field.dart';
import 'package:san_aa/features/auth/peresentation/view_model/auth_cubit.dart';
import 'package:san_aa/features/auth/peresentation/view_model/auth_states.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final formKey = GlobalKey<FormState>();

  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();
  bool _hasNavigatedToLogin = false;

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }

  Widget buildField({
    required String label,
    required String hint,
    required TextEditingController controller,
    bool isPassword = false,
    TextInputType keyboardType = TextInputType.text,
    TextInputAction action = TextInputAction.next,
    String? Function(String?)? validator,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 14.sp,
            fontWeight: FontWeight.w600,
            color: AppColors.textPrimary,
          ),
        ),
        SizedBox(height: 8.h),
        CustomTextFormField(
          controller: controller,
          hintText: hint,
          isPassword: isPassword,
          keyboardType: keyboardType,
          action: action,
          validator: validator,
          fillColor: AppColors.inputFill,
          borderRadius: BorderRadius.circular(10.r),
        ),
      ],
    );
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
              if (state is AuthRegisterSuccess && !_hasNavigatedToLogin) {
                _hasNavigatedToLogin = true;
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text(
                      'تم إنشاء الحساب بنجاح، يمكنك تسجيل الدخول الآن',
                    ),
                    backgroundColor: AppColors.success,
                  ),
                );
                Navigator.pushNamedAndRemoveUntil(
                  context,
                  AppRouter.login,
                  (route) => false,
                );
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
                    child: Form(
                      key: formKey,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          SizedBox(height: 15.h),

                          Center(
                            child: Image.asset(
                              'assets/images/logo.png',
                              height: 90.h,
                              fit: BoxFit.contain,
                            ),
                          ),

                          SizedBox(height: 12.h),

                          Text(
                            'إنشاء حساب جديد',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 22.sp,
                              fontWeight: FontWeight.bold,
                              color: AppColors.textPrimary,
                            ),
                          ),

                          SizedBox(height: 28.h),

                          buildField(
                            label: 'اسم المستخدم',
                            hint: 'أدخل اسمك',
                            controller: nameController,
                            validator: (value) {
                              if (value == null || value.trim().isEmpty) {
                                return 'من فضلك أدخل اسم المستخدم';
                              }
                              return null;
                            },
                          ),

                          SizedBox(height: 16.h),

                          buildField(
                            label: 'البريد الإلكتروني',
                            hint: 'example@gmail.com',
                            controller: emailController,
                            keyboardType: TextInputType.emailAddress,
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

                          SizedBox(height: 16.h),

                          buildField(
                            label: 'رقم الهاتف',
                            hint: '+20 10 0000 0000',
                            controller: phoneController,
                            keyboardType: TextInputType.phone,
                            validator: (value) {
                              if (value == null || value.trim().isEmpty) {
                                return 'من فضلك أدخل رقم الهاتف';
                              }
                              return null;
                            },
                          ),

                          SizedBox(height: 16.h),

                          buildField(
                            label: 'كلمة المرور',
                            hint: 'أدخل كلمة المرور',
                            controller: passwordController,
                            isPassword: true,
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'من فضلك أدخل كلمة المرور';
                              }
                              if (value.length < 6) {
                                return 'كلمة المرور يجب ألا تقل عن 6 أحرف';
                              }
                              return null;
                            },
                          ),

                          SizedBox(height: 16.h),

                          buildField(
                            label: 'تأكيد كلمة المرور',
                            hint: 'أعد إدخال كلمة المرور',
                            controller: confirmPasswordController,
                            isPassword: true,
                            action: TextInputAction.done,
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'من فضلك أكد كلمة المرور';
                              }
                              if (value != passwordController.text) {
                                return 'كلمتا المرور غير متطابقتين';
                              }
                              return null;
                            },
                          ),

                          SizedBox(height: 35.h),

                          CustomButton(
                            text: 'إنشاء حساب',
                            isLoading: state is AuthLoading,
                            backgroundColor: AppColors.secondary,
                            textColor: Colors.white,
                            height: 55.h,
                            onPressed: () {
                              if (formKey.currentState!.validate()) {
                                context.read<AuthCubit>().register(
                                  fullName: nameController.text.trim(),
                                  email: emailController.text.trim(),
                                  phone: phoneController.text.trim(),
                                  password: passwordController.text,
                                );
                              }
                            },
                          ),

                          SizedBox(height: 18.h),

                          Wrap(
                            alignment: WrapAlignment.center,
                            crossAxisAlignment: WrapCrossAlignment.center,
                            children: [
                              Text(
                                'لديك حساب بالفعل؟ ',
                                style: TextStyle(fontSize: 14.sp),
                              ),
                              TextButton(
                                onPressed: state is AuthLoading
                                    ? null
                                    : () {
                                        Navigator.pushReplacementNamed(
                                          context,
                                          AppRouter.login,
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
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
