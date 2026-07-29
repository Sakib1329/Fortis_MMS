import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../shared/theme/app_colors.dart';
import '../../../../shared/theme/app_text_styles.dart';
import '../../../../shared/theme/app_theme.dart';
import 'allocation_card_status_pill_widget.dart';

class AllocationCardHeader extends StatelessWidget {
  const AllocationCardHeader({
    super.key,
    required this.index,
    required this.machineCode,
    required this.machineName,
    required this.isExpanded,
    required this.hasLocationError,
    required this.statusText,
    required this.statusColor,
    this.onTapInfo,
  });

  final int index;
  final String machineCode;
  final String machineName;
  final bool isExpanded;
  final bool hasLocationError;
  final String statusText;
  final Color statusColor;
  final VoidCallback? onTapInfo;

  @override
  Widget build(BuildContext context) {
    final accent = hasLocationError ? AppColors.error : AppColors.primary;
    return Container(
      width: double.infinity,
      padding: EdgeInsets.fromLTRB(16.w, 14.h, 16.w, 12.h),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            accent.withValues(alpha: 0.14),
            accent.withValues(alpha: 0.04),
          ],
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 36.w,
            height: 36.w,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: accent,
              borderRadius: BorderRadius.circular(10.r),
            ),
            child: Text(
              '$index',
              style: AppTextStyles.bold.copyWith(
                color: Colors.white,
                fontSize: 15.sp,
                decoration: TextDecoration.none,
              ),
            ),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        machineCode,
                        style: AppTextStyles.bold.copyWith(
                          color: context.textColor,
                          fontSize: 15.sp,
                          decoration: TextDecoration.none,
                        ),
                      ),
                    ),
                    AllocationCardStatusPill(
                      text: statusText,
                      color: statusColor,
                    ),
                    if (onTapInfo != null) ...[
                      SizedBox(width: 8.w),
                      IconButton(
                        onPressed: onTapInfo,
                        icon: Icon(
                          Icons.info_outline_rounded,
                          color: AppColors.primary,
                          size: 20.sp,
                        ),
                        visualDensity: VisualDensity.compact,
                        padding: EdgeInsets.zero,
                        constraints: const BoxConstraints(),
                      ),
                    ],
                    SizedBox(width: 8.w),
                    AnimatedRotation(
                      turns: isExpanded ? 0.5 : 0,
                      duration: const Duration(milliseconds: 220),
                      child: Icon(
                        Icons.keyboard_arrow_down_rounded,
                        color: context.textTertiaryColor,
                        size: 26.sp,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 2.h),
                Text(
                  machineName.isEmpty ? 'Unnamed machine' : machineName,
                  style: AppTextStyles.medium.copyWith(
                    color: context.textSecondaryColor,
                    fontSize: 12.sp,
                    decoration: TextDecoration.none,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                if (hasLocationError) ...[
                  SizedBox(height: 8.h),
                  Row(
                    children: [
                      Icon(Icons.error_outline_rounded,
                          color: AppColors.error, size: 16.sp),
                      SizedBox(width: 6.w),
                      Expanded(
                        child: Text(
                          'Location is required before saving',
                          style: AppTextStyles.semiBold.copyWith(
                            color: AppColors.error,
                            fontSize: 11.sp,
                            decoration: TextDecoration.none,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
