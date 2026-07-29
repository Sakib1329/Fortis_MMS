import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/base/base_view.dart';
import '../../../shared/theme/app_spacing.dart';
import '../../../shared/theme/app_text_styles.dart';
import '../controllers/profile_controller.dart';

class ProfileView extends BaseView<ProfileController> {
  const ProfileView({super.key});

  @override
  bool get wrapWithScaffold => true;

  @override
  PreferredSizeWidget? buildAppBar(BuildContext context) {
    return AppBar(title: const Text('Profile'));
  }

  @override
  Widget buildView(BuildContext context) {
    final user = controller.user;
    return Padding(
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            user?.fullName ?? 'User',
            style: AppTextStyles.bold.copyWith(fontSize: 20.sp),
          ),
          SizedBox(height: AppSpacing.sm.h),
          Text(
            user?.designation ?? '',
            style: AppTextStyles.medium.copyWith(fontSize: 14.sp),
          ),
        ],
      ),
    );
  }
}
