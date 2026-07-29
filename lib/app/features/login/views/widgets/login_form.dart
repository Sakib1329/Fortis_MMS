import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../shared/theme/app_colors.dart';
import '../../../../shared/theme/app_text_styles.dart';
import '../../../../shared/theme/app_theme.dart';
import '../../../../shared/widgets/app_button.dart';
import '../../../../shared/widgets/app_text_field.dart';
import '../../../../shared/widgets/shake_widget.dart';
import '../../controllers/login_controller.dart';

class LoginForm extends GetView<LoginController> {
  const LoginForm({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _shakeField(
          context,
          controller.shakeEmail,
          () => controller.shakeEmail.value = false,
          controller.leftFieldSlide,
          controller.emailErrorText,
          controller.emailController,
          'User ID',
          'Enter your User ID',
          false,
        ),
        SizedBox(height: 20.h),
        _shakeField(
          context,
          controller.shakePassword,
          () => controller.shakePassword.value = false,
          controller.rightFieldSlide,
          controller.passwordErrorText,
          controller.passwordController,
          'Password',
          'Enter your password',
          true,
        ),
        SizedBox(height: 5.h),
        FadeTransition(
          opacity: controller.contentFade,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Obx(
                        () => Checkbox(
                          value: controller.rememberMe.value,
                          onChanged: controller.toggleRememberMe,
                          activeColor: AppColors.primary,
                          checkColor: isDark ? Colors.black : Colors.white,
                          side: BorderSide(
                            color: context.textSecondaryColor,
                            width: 1.5,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(4.r),
                          ),
                        ),
                      ),
                      Text(
                        'Remember Me',
                        style: AppTextStyles.medium.copyWith(
                          fontSize: 13.sp,
                          color: context.textSecondaryColor,
                        ),
                      ),
                    ],
                  ),
                  TextButton(
                    onPressed: controller.forgotPassword,
                    child: Text(
                      'Forgot Password?',
                      style: AppTextStyles.semiBold.copyWith(
                        fontSize: 13.sp,
                        color: isDark
                            ? AppColors.primaryLight
                            : AppColors.primary,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 25.h),
              Obx(
                () => AppButton(
                  label: 'Login',
                  isFullWidth: true,
                  isLoading: controller.isLoading.value,
                  onPressed: controller.login,
                ),
              ),
              SizedBox(height: 25.h),
              Column(
                children: [
                  Text(
                    'Powered by',
                    style: AppTextStyles.medium.copyWith(
                      color: context.textTertiaryColor,
                      fontSize: 10.sp,
                      letterSpacing: 1,
                    ),
                  ),
                  SizedBox(height: 4.h),
                  Text(
                    'Fortis Infotech Pvt. LTD',
                    style: AppTextStyles.bold.copyWith(
                      color: context.textColor,
                      fontSize: 14.sp,
                      letterSpacing: 1.2,
                    ),
                  ),
                  SizedBox(height: 6.h),
                  Obx(
                    () => Text(
                      'Version ${controller.appVersion.value}',
                      style: AppTextStyles.bold.copyWith(
                        color: AppColors.primary,
                        fontSize: 12.sp,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 30.h),
              Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.shield_rounded,
                        size: 14.sp,
                        color: context.textTertiaryColor,
                      ),
                      SizedBox(width: 6.w),
                      Text(
                        'Secure SSL Encrypted Connection',
                        style: AppTextStyles.regular.copyWith(
                          fontSize: 11.sp,
                          color: context.textTertiaryColor,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 10.h),
                  Text(
                    'By signing in, you agree to our ',
                    style: AppTextStyles.regular.copyWith(
                      fontSize: 11.sp,
                      color: context.textTertiaryColor.withValues(alpha: 0.8),
                      height: 1.4,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      GestureDetector(
                        onTap: () {},
                        child: Text(
                          'Terms of Service',
                          style: AppTextStyles.semiBold.copyWith(
                            fontSize: 11.sp,
                            color: isDark
                                ? AppColors.primaryLight
                                : AppColors.primary,
                            decoration: TextDecoration.underline,
                          ),
                        ),
                      ),
                      Text(
                        ' and ',
                        style: AppTextStyles.regular.copyWith(
                          fontSize: 11.sp,
                          color: context.textTertiaryColor.withValues(
                            alpha: 0.8,
                          ),
                        ),
                      ),
                      GestureDetector(
                        onTap: () {},
                        child: Text(
                          'Privacy Policy',
                          style: AppTextStyles.semiBold.copyWith(
                            fontSize: 11.sp,
                            color: isDark
                                ? AppColors.primaryLight
                                : AppColors.primary,
                            decoration: TextDecoration.underline,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _shakeField(
    BuildContext context,
    RxBool shake,
    VoidCallback onComplete,
    Animation<Offset> slide,
    RxnString error,
    TextEditingController ctrl,
    String label,
    String hint,
    bool obscure,
  ) {
    final isDark = context.isDark;

    return Obx(
      () => ShakeWidget(
        shake: shake.value,
        onAnimationComplete: onComplete,
        child: SlideTransition(
          position: slide,
          child: Obx(
            () => AppTextField(
              controller: ctrl,
              label: label,
              hint: hint,
              obscureText: obscure,
              errorText: error.value,
              focusedBorderColor:
                  isDark ? AppColors.primaryLight : AppColors.primary,
              fillColor: context.fieldBackgroundColor,
              textColor: context.textColor,
              borderColor: isDark
                  ? Colors.white.withValues(alpha: 0.15)
                  : context.borderColor,
              hintTextColor: context.textSecondaryColor,
            ),
          ),
        ),
      ),
    );
  }
}
