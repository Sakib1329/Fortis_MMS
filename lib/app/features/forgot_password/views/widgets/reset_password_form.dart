import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../shared/theme/app_colors.dart';
import '../../../../shared/theme/app_text_styles.dart';
import '../../../../shared/theme/app_theme.dart';
import '../../../../shared/widgets/app_button.dart';
import '../../../../shared/widgets/app_text_field.dart';
import '../../../../shared/widgets/shake_widget.dart';
import '../../controllers/forgot_password_controller.dart';

class ResetPasswordForm extends GetView<ForgotPasswordController> {
  const ResetPasswordForm({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDark;
    final focusedColor = isDark ? AppColors.primaryLight : AppColors.primary;
    final fieldBorderColor = isDark
        ? Colors.white.withValues(alpha: 0.15)
        : context.borderColor;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Obx(
          () => ShakeWidget(
            shake: controller.shakeNewPassword.value,
            onAnimationComplete: () => controller.shakeNewPassword.value = false,
            child: AppTextField(
              controller: controller.newPasswordController,
              label: 'New Password',
              hint: 'Enter a strong password',
              obscureText: true,
              errorText: controller.newPasswordError.value,
              focusedBorderColor: focusedColor,
              fillColor: context.fieldBackgroundColor,
              textColor: context.textColor,
              borderColor: fieldBorderColor,
              hintTextColor: context.textSecondaryColor,
            ),
          ),
        ),
        SizedBox(height: 12.h),
        Obx(
          () => Wrap(
            spacing: 12.w,
            runSpacing: 8.h,
            children: [
              _buildRequirement(context, 'Uppercase', controller.hasUppercase.value),
              _buildRequirement(context, 'Lowercase', controller.hasLowercase.value),
              _buildRequirement(context, 'Number', controller.hasNumber.value),
              _buildRequirement(context, 'Symbol', controller.hasSpecial.value),
              _buildRequirement(
                context,
                '8+ Characters',
                controller.hasMinLength.value,
              ),
            ],
          ),
        ),
        SizedBox(height: 20.h),
        Obx(
          () => ShakeWidget(
            shake: controller.shakeConfirmPassword.value,
            onAnimationComplete: () =>
                controller.shakeConfirmPassword.value = false,
            child: AppTextField(
              controller: controller.confirmPasswordController,
              label: 'Confirm Password',
              hint: 'Re-enter new password',
              obscureText: true,
              focusedBorderColor: focusedColor,
              errorText: controller.confirmPasswordError.value,
              fillColor: context.fieldBackgroundColor,
              textColor: context.textColor,
              borderColor: fieldBorderColor,
              hintTextColor: context.textSecondaryColor,
            ),
          ),
        ),
        SizedBox(height: 25.h),
        AppButton(
          label: 'Finalize Reset',
          isFullWidth: true,
          onPressed: controller.resetPassword,
        ),
        SizedBox(height: 30.h),
      ],
    );
  }

  Widget _buildRequirement(BuildContext context, String label, bool isMet) {
    final isDark = context.isDark;
    final activeColor = isDark ? AppColors.primaryLight : AppColors.primary;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(
          isMet ? Icons.check_circle_rounded : Icons.radio_button_unchecked_rounded,
          size: 14.sp,
          color: isMet ? activeColor : context.textSecondaryColor,
        ),
        SizedBox(width: 4.w),
        Text(
          label,
          style: AppTextStyles.medium.copyWith(
            fontSize: 12.sp,
            color: isMet ? context.textColor : context.textSecondaryColor,
          ),
        ),
      ],
    );
  }
}
