import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../shared/theme/app_colors.dart';
import '../../../../shared/theme/app_text_styles.dart';
import '../../../../shared/theme/app_theme.dart';

/// Data class for a single detail field row.
class DetailField {
  const DetailField(this.icon, this.iconColor, this.label, this.value);

  final IconData icon;
  final Color iconColor;
  final String label;
  final String value;
}

/// Section header with a colored accent bar.
class MachineDetailSectionHeader extends StatelessWidget {
  const MachineDetailSectionHeader(this.title, {super.key});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 3.w,
          height: 16.h,
          decoration: BoxDecoration(
            color: AppColors.primary,
            borderRadius: BorderRadius.circular(2.r),
          ),
        ),
        SizedBox(width: 8.w),
        Text(
          title,
          style: AppTextStyles.semiBold.copyWith(
            color: context.textSecondaryColor,
            fontSize: 13.sp,
            letterSpacing: 0.3,
          ),
        ),
      ],
    );
  }
}

/// A single detail row card with icon, label, and value.
class MachineDetailRow extends StatelessWidget {
  const MachineDetailRow(this.field, {super.key});

  final DetailField field;

  @override
  Widget build(BuildContext context) {
    final value = field.value.isEmpty ? 'N/A' : field.value;

    return Container(
      margin: EdgeInsets.only(bottom: 12.h),
      padding: EdgeInsets.all(14.r),
      decoration: BoxDecoration(
        color: context.surfaceColor,
        borderRadius: BorderRadius.circular(14.r),
        border: Border.all(
          color: context.borderColor.withValues(alpha: 0.25),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: EdgeInsets.all(10.r),
            decoration: BoxDecoration(
              color: field.iconColor.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(12.r),
            ),
            child: Icon(
              field.icon,
              color: field.iconColor,
              size: 20.sp,
            ),
          ),
          SizedBox(width: 14.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  field.label,
                  style: AppTextStyles.medium.copyWith(
                    color: context.textTertiaryColor,
                    fontSize: 11.sp,
                    letterSpacing: 0.3,
                  ),
                ),
                SizedBox(height: 6.h),
                Text(
                  value,
                  style: AppTextStyles.semiBold.copyWith(
                    color: context.textColor,
                    fontSize: 14.sp,
                    height: 1.45,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Remarks section with icon and text.
class MachineDetailRemarks extends StatelessWidget {
  const MachineDetailRemarks(this.remarks, {super.key});

  final String remarks;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(14.r),
      decoration: BoxDecoration(
        color: context.surfaceColor,
        borderRadius: BorderRadius.circular(14.r),
        border: Border.all(
          color: context.borderColor.withValues(alpha: 0.4),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            Icons.notes_rounded,
            color: context.textTertiaryColor,
            size: 20.sp,
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Text(
              remarks,
              style: AppTextStyles.regular.copyWith(
                color: context.textColor,
                fontSize: 14.sp,
                height: 1.45,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
