import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../shared/theme/app_colors.dart';
import '../../../shared/theme/app_text_styles.dart';
import '../../../shared/theme/app_theme.dart';

class TermsConditionsView extends StatelessWidget {
  const TermsConditionsView({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Terms & Conditions',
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
              icon: Icons.gavel_rounded,
              iconColor: Colors.deepPurple,
              title: '1. Acceptance of Terms',
              content:
                  'By accessing and using the Fortis MMS (Machine Management System) application, you acknowledge that you have read, understood, and agree to be bound by these Terms & Conditions. These terms apply to all authorized employees and users of this application.',
            ),
            _buildSection(
              context,
              isDark,
              icon: Icons.person_pin_outlined,
              iconColor: Colors.blue,
              title: '2. Authorized Use',
              content:
                  'This application is intended exclusively for authorized Fortis Garments employees. Use of this application is restricted to legitimate business purposes only, including:\n\n• Viewing and managing machine information\n• Recording and tracking machine allocations\n• Accessing your personal employee account details\n• Performing duties as assigned by your designation\n\nAny unauthorized access, misuse, or sharing of login credentials is strictly prohibited.',
            ),
            _buildSection(
              context,
              isDark,
              icon: Icons.no_accounts_outlined,
              iconColor: Colors.orange,
              title: '3. Account Registration & Management',
              content:
                  'User accounts on this platform are created and managed solely by the Fortis Garments IT and administrative team. You cannot self-register or create an account independently.\n\n• Accounts are created by the IT department upon employment\n• Account credentials must not be shared with any other person\n• You are responsible for maintaining the confidentiality of your credentials\n• Any suspected unauthorized access must be reported immediately to IT support',
            ),
            _buildSection(
              context,
              isDark,
              icon: Icons.rule_outlined,
              iconColor: Colors.red,
              title: '4. Prohibited Activities',
              content:
                  'Users are strictly prohibited from:\n\n• Sharing login credentials with other individuals\n• Accessing the application for non-business purposes\n• Attempting to modify, reverse-engineer, or tamper with the application\n• Entering false or misleading data into the system\n• Using the application to access unauthorized data\n• Any activity that disrupts the normal operation of the system',
            ),
            _buildSection(
              context,
              isDark,
              icon: Icons.data_usage_outlined,
              iconColor: Colors.teal,
              title: '5. Data Accuracy & Responsibility',
              content:
                  'Users are responsible for the accuracy of data they enter into the system. Incorrect machine allocation records can impact operational efficiency. Always verify information before submission. Fortis Garments reserves the right to audit usage logs and activity records.',
            ),
            _buildSection(
              context,
              isDark,
              icon: Icons.devices_outlined,
              iconColor: Colors.indigo,
              title: '6. Device & Access Security',
              content:
                  'You are responsible for the security of any device used to access this application:\n\n• Always log out when not using the application\n• Do not access the application on untrusted or shared devices\n• Report any lost or stolen devices to IT immediately\n• Keep your device\'s operating system and security software up to date',
            ),
            _buildSection(
              context,
              isDark,
              icon: Icons.work_off_outlined,
              iconColor: Colors.brown,
              title: '7. Termination of Access',
              content:
                  'Access to this application may be terminated at any time by Fortis Garments for reasons including but not limited to:\n\n• Violation of these Terms & Conditions\n• Employment termination or resignation\n• Extended period of inactivity\n• Security concerns or policy violations\n\nUpon termination, all access credentials will be revoked.',
            ),
            _buildSection(
              context,
              isDark,
              icon: Icons.shield_outlined,
              iconColor: Colors.green,
              title: '8. Intellectual Property',
              content:
                  'The Fortis MMS application, including all its features, designs, and underlying code, is the intellectual property of Fortis Garments. No part of this application may be copied, reproduced, or distributed without prior written permission from the management.',
            ),
            _buildSection(
              context,
              isDark,
              icon: Icons.update_outlined,
              iconColor: Colors.cyan,
              title: '9. Amendments',
              content:
                  'Fortis Garments reserves the right to modify these Terms & Conditions at any time. Users will be notified of significant changes through the application. Continued use of the application after any changes constitutes acceptance of the updated terms.',
            ),
            _buildSection(
              context,
              isDark,
              icon: Icons.contact_support_outlined,
              iconColor: AppColors.primary,
              title: '10. Contact & Support',
              content:
                  'For any questions, technical issues, or concerns regarding these terms or the application, please contact:\n\nIT Support Team\nEmail: it@fortisgarments.com\nOrganization: Fortis Garments',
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
            Colors.deepPurple.withValues(alpha: 0.15),
            Colors.deepPurple.withValues(alpha: 0.05),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(
          color: Colors.deepPurple.withValues(alpha: 0.2),
        ),
      ),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(12.r),
            decoration: BoxDecoration(
              color: Colors.deepPurple.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(12.r),
            ),
            child: Icon(
              Icons.description_rounded,
              color: Colors.deepPurple,
              size: 28.sp,
            ),
          ),
          SizedBox(width: 16.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Terms & Conditions',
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
