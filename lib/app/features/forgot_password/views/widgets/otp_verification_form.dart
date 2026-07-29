import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:pin_code_text_field/pin_code_text_field.dart';

import '../../../../shared/theme/app_colors.dart';
import '../../../../shared/theme/app_text_styles.dart';
import '../../../../shared/theme/app_theme.dart';
import '../../controllers/forgot_password_controller.dart';

class OtpVerificationForm extends GetView<ForgotPasswordController> {
  const OtpVerificationForm({super.key});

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
        Center(
          child: PinCodeTextField(
            autofocus: false,
            controller: controller.pinController,
            hideCharacter: false,
            highlight: true,
            highlightColor: focusedColor,
            defaultBorderColor: fieldBorderColor,
            hasTextBorderColor: focusedColor,
            pinBoxColor: context.fieldBackgroundColor,
            highlightPinBoxColor: context.fieldBackgroundColor,
            maxLength: 6,
            onDone: controller.verifyOtp,
            pinBoxWidth: 45.w,
            pinBoxHeight: 55.h,
            hasUnderline: false,
            wrapAlignment: WrapAlignment.spaceAround,
            pinBoxDecoration: ProvidedPinBoxDecoration.defaultPinBoxDecoration,
            pinTextStyle: AppTextStyles.bold.copyWith(
              color: context.textColor,
              fontSize: 24.sp,
            ),
            pinTextAnimatedSwitcherTransition:
                ProvidedPinBoxTextAnimation.scalingTransition,
            pinBoxRadius: 12,
            pinTextAnimatedSwitcherDuration:
                const Duration(milliseconds: 300),
            highlightAnimation: true,
            highlightAnimationBeginColor: fieldBorderColor,
            highlightAnimationEndColor: focusedColor,
            keyboardType: TextInputType.number,
          ),
        ),
        const Spacer(),
        Center(
          child: RichText(
            text: TextSpan(
              style: AppTextStyles.regular.copyWith(
                fontSize: 13.sp,
                color: context.textSecondaryColor,
              ),
              children: [
                const TextSpan(text: "Didn't get a code? "),
                TextSpan(
                  text: 'Resend',
                  style: AppTextStyles.semiBold.copyWith(
                    fontSize: 13.sp,
                    color: isDark ? AppColors.primaryLight : AppColors.primary,
                  ),
                  recognizer: TapGestureRecognizer()
                    ..onTap = controller.resendOtp,
                ),
              ],
            ),
          ),
        ),

        SizedBox(height: 30.h),
      ],
    );
  }
}
