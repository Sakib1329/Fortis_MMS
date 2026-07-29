import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/base/base_view.dart';
import '../../../shared/theme/app_spacing.dart';
import '../../../shared/theme/app_text_styles.dart';
import '../../../shared/widgets/app_button.dart';
import '../controllers/register_controller.dart';

class RegisterView extends BaseView<RegisterController> {
  const RegisterView({super.key});

  @override
  bool get wrapWithScaffold => true;

  @override
  PreferredSizeWidget? buildAppBar(BuildContext context) {
    return AppBar(title: const Text('Register'));
  }

  @override
  Widget buildView(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Column(
        children: [
          Text(
            'Registration is managed by your administrator.',
            style: AppTextStyles.medium.copyWith(fontSize: 14.sp),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: AppSpacing.lg.h),
          AppButton(
            label: 'Back to Login',
            isFullWidth: true,
            onPressed: controller.goToLogin,
          ),
        ],
      ),
    );
  }
}
