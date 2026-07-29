import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../shared/theme/app_colors.dart';
import '../../../shared/theme/app_text_styles.dart';
import '../../../shared/theme/app_theme.dart';

class PrivacyPolicyView extends StatelessWidget {
  const PrivacyPolicyView({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Privacy Policy',
          style: AppTextStyles.bold.copyWith(
            color: context.textColor,
            fontSize: 18.sp,
          ),
        ),
        leading: IconButton(
          icon: Icon(Icons.arrow_back_rounded, color: context.textColor),
          onPressed: () => Get.back(),
        ),
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: EdgeInsets.fromLTRB(16.w, 16.h, 16.w, 32.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeader(context, isDark),
            SizedBox(height: 24.h),
            _buildSection(
              context,
              isDark,
              icon: Icons.info_outline_rounded,
              iconColor: Colors.blue,
              title: '1. Introduction',
              content:
                  'This Privacy Policy describes how Fortis Garments ("we", "us", or "our") collects, uses, and protects information in relation to the Fortis MMS (Machine Management System) mobile application. This is an in-house enterprise application intended solely for authorized Fortis Garments employees.',
            ),
            _buildSection(
              context,
              isDark,
              icon: Icons.lock_outline_rounded,
              iconColor: Colors.indigo,
              title: '2. Information We Collect',
              content:
                  'We collect the following types of information:\n\n• Employee credentials (username and password) for authentication\n• User profile data including name, employee ID, designation, email, and mobile number\n• Machine allocation activity and usage logs within the application\n• Device information for app functionality and security purposes\n• Session data to maintain your login state',
            ),
            _buildSection(
              context,
              isDark,
              icon: Icons.settings_applications_outlined,
              iconColor: Colors.teal,
              title: '3. How We Use Your Information',
              content:
                  'Your information is used exclusively for the following purposes:\n\n• Authenticating and authorizing access to the application\n• Displaying your profile and account details\n• Recording and tracking machine allocation activities\n• Maintaining operational records for internal management\n• Ensuring the security and integrity of the system\n• Providing technical support when needed',
            ),
            _buildSection(
              context,
              isDark,
              icon: Icons.share_outlined,
              iconColor: Colors.orange,
              title: '4. Data Sharing',
              content:
                  'Your personal data is NOT shared with any third parties. All data processed through this application remains strictly within the Fortis Garments internal systems. Access is limited to authorized IT and administrative personnel only.',
            ),
            _buildSection(
              context,
              isDark,
              icon: Icons.security_outlined,
              iconColor: Colors.green,
              title: '5. Data Security',
              content:
                  'We implement appropriate technical and organizational measures to protect your information:\n\n• Secure authentication with token-based sessions\n• Encrypted data transmission over HTTPS\n• Role-based access control within the application\n• Automatic session expiry after inactivity\n• Data access restricted to authorized personnel only',
            ),
            _buildSection(
              context,
              isDark,
              icon: Icons.manage_accounts_outlined,
              iconColor: Colors.purple,
              title: '6. Account Management',
              content:
                  'Accounts on this platform are created and managed exclusively by the IT and administrative team at Fortis Garments. Users cannot self-register. If you need to update your account information or request account deletion, please contact:\n\nIT Support: it@fortisgarments.com',
            ),
            _buildSection(
              context,
              isDark,
              icon: Icons.storage_outlined,
              iconColor: Colors.brown,
              title: '7. Data Retention',
              content:
                  'User data and activity logs are retained in accordance with Fortis Garments\' internal data retention policies. Machine allocation records are preserved for operational and audit purposes as required by company policy.',
            ),
            _buildSection(
              context,
              isDark,
              icon: Icons.update_outlined,
              iconColor: Colors.cyan,
              title: '8. Changes to This Policy',
              content:
                  'We may update this Privacy Policy from time to time. Any changes will be reflected in an updated version of the application. Continued use of the application following any updates constitutes acceptance of the revised policy.',
            ),
            _buildSection(
              context,
              isDark,
              icon: Icons.contact_support_outlined,
              iconColor: AppColors.primary,
              title: '9. Contact Us',
              content:
                  'If you have any questions or concerns about this Privacy Policy or how your data is handled, please contact the IT department:\n\nEmail: it@fortisgarments.com\nOrganization: Fortis Garments',
            ),
            SizedBox(height: 16.h),
            _buildFooter(context, isDark),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context, bool isDark) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(20.r),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            AppColors.primary.withValues(alpha: 0.15),
            AppColors.primary.withValues(alpha: 0.05),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(
          color: AppColors.primary.withValues(alpha: 0.2),
        ),
      ),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(12.r),
            decoration: BoxDecoration(
              color: AppColors.primary.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(12.r),
            ),
            child: Icon(
              Icons.privacy_tip_rounded,
              color: AppColors.primary,
              size: 28.sp,
            ),
          ),
          SizedBox(width: 16.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Privacy Policy',
                  style: AppTextStyles.bold.copyWith(
                    color: context.textColor,
                    fontSize: 18.sp,
                  ),
                ),
                SizedBox(height: 4.h),
                Text(
                  'Last updated: May 2025\nFortis Garments — Internal Use Only',
                  style: AppTextStyles.regular.copyWith(
                    color: context.textSecondaryColor,
                    fontSize: 12.sp,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSection(
    BuildContext context,
    bool isDark, {
    required IconData icon,
    required Color iconColor,
    required String title,
    required String content,
  }) {
    return Container(
      width: double.infinity,
      margin: EdgeInsets.only(bottom: 16.h),
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: [
          BoxShadow(
            color: isDark ? Colors.black12 : Colors.grey.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
        border: Border.all(
          color: isDark ? Colors.white10 : Colors.grey.withValues(alpha: 0.1),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: EdgeInsets.all(8.r),
                decoration: BoxDecoration(
                  color: iconColor.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(10.r),
                ),
                child: Icon(icon, color: iconColor, size: 18.sp),
              ),
              SizedBox(width: 12.w),
              Expanded(
                child: Text(
                  title,
                  style: AppTextStyles.semiBold.copyWith(
                    color: context.textColor,
                    fontSize: 15.sp,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 12.h),
          Text(
            content,
            style: AppTextStyles.regular.copyWith(
              color: context.textSecondaryColor,
              fontSize: 13.5.sp,
              height: 1.6,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFooter(BuildContext context, bool isDark) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: isDark ? Colors.white.withValues(alpha: 0.04) : Colors.grey.withValues(alpha: 0.06),
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(
          color: isDark ? Colors.white10 : Colors.grey.withValues(alpha: 0.12),
        ),
      ),
      child: Text(
        '© 2025 Fortis Garments. All rights reserved.\nThis application is for internal use only.',
        textAlign: TextAlign.center,
        style: AppTextStyles.regular.copyWith(
          color: context.textTertiaryColor,
          fontSize: 12.sp,
          height: 1.5,
        ),
      ),
    );
  }
}
