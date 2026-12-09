import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:san_aa/core/constants/app_colors.dart';
import 'package:san_aa/core/widgets/custom_button.dart';
import 'package:san_aa/core/widgets/custom_text_form_field.dart';

class RateServiceDialog extends StatefulWidget {
  final String workerName;
  final void Function(int rating, String comment) onSubmit;

  const RateServiceDialog({
    super.key,
    required this.workerName,
    required this.onSubmit,
  });

  @override
  State<RateServiceDialog> createState() => _RateServiceDialogState();
}

class _RateServiceDialogState extends State<RateServiceDialog> {
  int _rating = 5;
  final _commentController = TextEditingController();

  @override
  void dispose() {
    _commentController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Dialog(
        backgroundColor: AppColors.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20.r),
        ),
        insetPadding: EdgeInsets.symmetric(horizontal: 22.w),
        child: Padding(
          padding: EdgeInsets.all(20.r),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'قيّم خدمة ${widget.workerName}',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 17.sp,
                  fontWeight: FontWeight.bold,
                  color: AppColors.maroon,
                ),
              ),
              SizedBox(height: 12.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(5, (index) {
                  final star = index + 1;
                  return IconButton(
                    onPressed: () => setState(() => _rating = star),
                    icon: Icon(
                      star <= _rating
                          ? Icons.star_rounded
                          : Icons.star_outline_rounded,
                      color: AppColors.goldAccent,
                      size: 32.r,
                    ),
                  );
                }),
              ),
              SizedBox(height: 10.h),
              CustomTextFormField(
                controller: _commentController,
                hintText: 'اكتب رأيك في الخدمة (اختياري)',
                maxLines: 3,
                minLines: 2,
                action: TextInputAction.done,
              ),
              SizedBox(height: 16.h),
              CustomButton(
                text: 'إرسال التقييم',
                backgroundColor: AppColors.maroon,
                textColor: AppColors.white,
                onPressed: () {
                  Navigator.of(context).pop();
                  widget.onSubmit(_rating, _commentController.text.trim());
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
