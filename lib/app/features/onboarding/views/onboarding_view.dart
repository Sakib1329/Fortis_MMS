import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/base/base_view.dart';
import '../../../shared/theme/app_colors.dart';
import '../../../shared/theme/app_spacing.dart';
import '../../../shared/theme/app_text_styles.dart';
import '../../../shared/widgets/app_button.dart';
import '../controllers/onboarding_controller.dart';

class OnboardingView extends BaseView<OnboardingController> {
  const OnboardingView({super.key});

  @override
  bool get wrapWithScaffold => true;

  @override
  Widget buildView(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.precision_manufacturing_rounded,
              size: 80.sp, color: AppColors.primary),
          SizedBox(height: AppSpacing.lg.h),
          Text(
            'Welcome to Fortis MMS',
            style: AppTextStyles.bold.copyWith(fontSize: 22.sp),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: AppSpacing.sm.h),
          Text(
            'Manage machine allocation and information in one place.',
            style: AppTextStyles.medium.copyWith(fontSize: 14.sp),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: AppSpacing.xl.h),
          AppButton(
            label: 'Get Started',
            isFullWidth: true,
            onPressed: controller.completeOnboarding,
          ),
        ],
      ),
    );
  }
}
