import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../core/base/base_view.dart';
import '../../../shared/theme/app_colors.dart';
import '../../../shared/theme/app_text_styles.dart';
import '../../../shared/theme/app_theme.dart';
import '../controllers/account_information_controller.dart';
import 'widgets/account_info_widgets.dart';

class AccountInformationView extends BaseView<AccountInformationController> {
  const AccountInformationView({super.key});

  @override
  bool get wrapWithScaffold => true;

  @override
  PreferredSizeWidget? buildAppBar(BuildContext context) {
    return AppBar(
      title: Text(
        'Account Information',
        style: AppTextStyles.bold.copyWith(
          color: context.textColor,
          fontSize: 18.sp,
        ),
      ),
      leading: IconButton(
        icon: Icon(Icons.arrow_back_rounded, color: context.textColor),
        onPressed: () => Get.back(),
      ),
    );
  }

  @override
  Widget buildView(BuildContext context) {
    final user = controller.user.value;
    if (user == null) {
      return const Center(child: CircularProgressIndicator());
    }

    final isDark = Theme.of(context).brightness == Brightness.dark;

    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: EdgeInsets.fromLTRB(16.w, 8.h, 16.w, 32.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          AccountProfileHero(user: user, isDark: isDark),
          SizedBox(height: 24.h),
          const AccountInfoSectionTitle(title: 'Personal Details'),
          AccountDetailRow(
            icon: Icons.person_outline_rounded,
            iconColor: Colors.blue,
            label: 'User ID',
            value: user.userId.toString(),
          ),
          AccountDetailRow(
            icon: Icons.badge_outlined,
            iconColor: Colors.indigo,
            label: 'Username',
            value: user.username,
          ),
          SizedBox(height: 8.h),
          const AccountInfoSectionTitle(title: 'Contact Information'),
          AccountDetailRow(
            icon: Icons.email_outlined,
            iconColor: Colors.orange,
            label: 'Email',
            value: user.email,
          ),
          AccountDetailRow(
            icon: Icons.phone_android_outlined,
            iconColor: AppColors.success,
            label: 'Mobile',
            value: user.mobile,
          ),
          SizedBox(height: 8.h),
          const AccountInfoSectionTitle(title: 'Employment Details'),
          AccountDetailRow(
            icon: Icons.work_outline_rounded,
            iconColor: Colors.purple,
            label: 'Designation',
            value: user.designation,
          ),
          AccountDetailRow(
            icon: Icons.assignment_ind_outlined,
            iconColor: Colors.teal,
            label: 'Employee ID',
            value: user.employeeId.toString(),
          ),
          AccountDetailRow(
            icon: Icons.business_center_outlined,
            iconColor: AppColors.warning,
            label: 'Business Zone',
            value: user.businessZoneName,
          ),
        ],
      ),
    );
  }
}
