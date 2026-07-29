import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../shared/theme/app_colors.dart';
import '../../../../shared/theme/app_text_styles.dart';
import '../../../../shared/theme/app_theme.dart';

class MachineDetailHeader extends StatelessWidget {
  const MachineDetailHeader({
    super.key,
    required this.machineCode,
    required this.machineName,
    required this.machineSubCategoryName,
    required this.status,
    required this.statusColor,
  });

  final String machineCode;
  final String machineName;
  final String machineSubCategoryName;
  final String status;
  final Color statusColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(18.r),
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
          Container(
            padding: EdgeInsets.all(12.r),
            decoration: BoxDecoration(
              color: context.fieldBackgroundColor,
              borderRadius: BorderRadius.circular(12.r),
            ),
            child: Icon(
              Icons.precision_manufacturing_rounded,
              color: AppColors.primary,
              size: 26.sp,
            ),
          ),
          SizedBox(width: 14.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  machineCode,
                  style: AppTextStyles.bold.copyWith(
                    color: context.textColor,
                    fontSize: 17.sp,
                  ),
                ),
                SizedBox(height: 4.h),
                Text(
                  machineName,
                  style: AppTextStyles.medium.copyWith(
                    color: context.textSecondaryColor,
                    fontSize: 14.sp,
                  ),
                ),
                if (machineSubCategoryName.isNotEmpty) ...[
                  SizedBox(height: 2.h),
                  Text(
                    machineSubCategoryName,
                    style: AppTextStyles.regular.copyWith(
                      color: context.textTertiaryColor,
                      fontSize: 12.sp,
                    ),
                  ),
                ],
              ],
            ),
          ),
          SizedBox(width: 10.w),
          Container(
            padding: EdgeInsets.symmetric(
              horizontal: 10.w,
              vertical: 5.h,
            ),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(6.r),
              border: Border.all(
                color: statusColor.withValues(alpha: 0.35),
              ),
            ),
            child: Text(
              status,
              style: AppTextStyles.semiBold.copyWith(
                color: statusColor,
                fontSize: 11.sp,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
