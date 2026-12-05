import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/base/base_view.dart';
import '../../../shared/theme/app_colors.dart';
import '../../../shared/theme/app_text_styles.dart';
import '../../../shared/theme/app_theme.dart';
import '../controllers/settings_controller.dart';
import 'widgets/settings_profile_card.dart';
import 'widgets/settings_tile.dart';

class SettingsView extends BaseView<SettingsController> {
  const SettingsView({super.key});

  @override
  Widget buildView(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final user = controller.currentUser;
    final fullName = user?.fullName ?? 'Unknown User';
    final initials = fullName.isNotEmpty
        ? fullName
            .trim()
            .split(' ')
            .map((e) => e.isNotEmpty ? e[0] : '')
            .take(2)
            .join()
            .toUpperCase()
        : '?';
    final designation = user?.designation ?? 'Employee';

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SettingsProfileCard(
            isDark: isDark,
            fullName: fullName,
            initials: initials,
            designation: designation,
          ),
          SizedBox(height: 24.h),
          Text(
            'General Settings',
            style: AppTextStyles.bold.copyWith(
              color: context.textColor,
              fontSize: 16.sp,
            ),
          ),
          SizedBox(height: 12.h),
          Expanded(
            child: ListView(
              physics: const BouncingScrollPhysics(),
              children: [
                SettingsTile(
                  icon: Icons.person_outline_rounded,
                  title: 'Account Information',
                  onTap: controller.openAccountInformation,
                ),
                SettingsTile(
                  icon: Icons.dark_mode_outlined,
                  title: 'Dark Mode',
                  trailing: Switch(
                    value: isDark,
                    onChanged: controller.toggleDarkMode,
                    activeThumbColor: AppColors.primary,
                  ),
                ),
                _DeleteAccountTile(
                  onTap: controller.showDeleteAccountDialog,
                ),

                SettingsTile(
                  icon: Icons.privacy_tip_outlined,
                  title: 'Privacy Policy',
                  onTap: controller.openPrivacyPolicy,
                ),
                SettingsTile(
                  icon: Icons.description_outlined,
                  title: 'Terms & Conditions',
                  onTap: controller.openTermsConditions,
                ),
                SizedBox(height: 24.h),
                SettingsLogoutButton(onLogout: controller.logout),
                SizedBox(height: 12.h),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _DeleteAccountTile extends StatelessWidget {
  const _DeleteAccountTile({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      margin: EdgeInsets.only(bottom: 12.h),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: [
          BoxShadow(
            color: isDark ? Colors.black12 : Colors.grey.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
        border: Border.all(
          color: Colors.red.withValues(alpha: 0.2),
        ),
      ),
      child: Material(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(16.r),
        child: ListTile(
          contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 4.h),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.r)),
          leading: Container(
            padding: EdgeInsets.all(10.r),
            decoration: BoxDecoration(
              color: Colors.red.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(12.r),
            ),
            child: Icon(Icons.delete_outline_rounded, color: Colors.red, size: 22.sp),
          ),
          title: Text(
            'Delete Account',
            style: AppTextStyles.semiBold.copyWith(
              color: Colors.red,
              fontSize: 15.sp,
            ),
          ),
          trailing: Icon(
            Icons.chevron_right_rounded,
            color: Colors.red.withValues(alpha: 0.5),
            size: 24.sp,
          ),
          onTap: onTap,
        ),
      ),
    );
  }
}
