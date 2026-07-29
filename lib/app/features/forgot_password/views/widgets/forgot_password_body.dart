import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../shared/theme/app_colors.dart';
import '../../../../shared/theme/app_text_styles.dart';
import '../../../../shared/theme/app_theme.dart';
import '../../controllers/forgot_password_controller.dart';
import 'otp_verification_form.dart';
import 'reset_password_form.dart';

class ForgotPasswordBody extends GetView<ForgotPasswordController> {
  const ForgotPasswordBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Obx(() => _buildHeader(context)),
        SizedBox(height: 24.h),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(
            2,
            (index) => Obx(() => _buildDot(context, index)),
          ),
        ),
        SizedBox(height: 28.h),
        Expanded(
          child: Obx(
            () => AnimatedSwitcher(
              duration: const Duration(milliseconds: 300),
              child: controller.currentPage.value == 0
                  ? const OtpVerificationForm(key: ValueKey(0))
                  : const ResetPasswordForm(key: ValueKey(1)),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildHeader(BuildContext context) {
    final isOtpStep = controller.currentPage.value == 0;

    return Column(
      children: [
        RichText(
          textAlign: TextAlign.center,
          text: TextSpan(
            style: AppTextStyles.bold.copyWith(
              fontSize: 28.sp,
              color: context.textColor,
              letterSpacing: 1.5,
            ),
            children: [
              TextSpan(text: isOtpStep ? 'Verify ' : 'Reset '),
              TextSpan(
                text: isOtpStep ? 'OTP' : 'Password',
                style: AppTextStyles.bold.copyWith(
                  color: AppColors.primaryLight,
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: 5.h),
        Obx(
          () => Text(
            isOtpStep
                ? 'Enter the 6-digit code sent to ${controller.email.value}'
                : 'Create a new password for your account',
            style: AppTextStyles.medium.copyWith(
              fontSize: 12.sp,
              color: context.textTertiaryColor,
              height: 1.5,
            ),
            textAlign: TextAlign.center,
          ),
        ),
      ],
    );
  }

  Widget _buildDot(BuildContext context, int index) {
    final isActive = controller.currentPage.value == index;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      margin: EdgeInsets.symmetric(horizontal: 5.w),
      height: 6.h,
      width: isActive ? 22.w : 6.w,
      decoration: BoxDecoration(
        color: isActive
            ? (context.isDark ? AppColors.primaryLight : AppColors.primary)
            : context.borderColor,
        borderRadius: BorderRadius.circular(4.r),
      ),
    );
  }
}
