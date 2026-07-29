import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../domain/entities/machine_entity.dart';
import '../../../routes/app_routes.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_spacing.dart';
import '../../theme/app_text_styles.dart';
import '../../theme/app_theme.dart';

class MachineListMachineCard extends StatelessWidget {
  const MachineListMachineCard({super.key, required this.machine});

  final MachineEntity machine;

  @override
  Widget build(BuildContext context) {
    final status = machine.machineStatusName;
    final statusColor = status.toLowerCase() == 'active'
        ? AppColors.success
        : AppColors.warning;
    final locationStr = machine.locationName.isNotEmpty
        ? machine.locationName
        : (machine.machineLocation.isNotEmpty
            ? machine.machineLocation
            : 'Unallocated');

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () => Get.toNamed(AppRoutes.machineDetail, arguments: machine),
        borderRadius: BorderRadius.circular(AppSpacing.radiusXl.r),
        child: Ink(
          decoration: BoxDecoration(
            color: context.surfaceColor,
            borderRadius: BorderRadius.circular(AppSpacing.radiusXl.r),
            border: Border.all(
              color: context.borderColor.withValues(alpha: 0.5),
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(
                  alpha: context.isDark ? 0.2 : 0.03,
                ),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Padding(
            padding: EdgeInsets.all(AppSpacing.base.r),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            machine.machineCode,
                            style: AppTextStyles.bold.copyWith(
                              color: AppColors.primary,
                              fontSize: 16.sp,
                            ),
                          ),
                          SizedBox(height: AppSpacing.xs.h),
                          Text(
                            machine.machineName,
                            style: AppTextStyles.semiBold.copyWith(
                              color: context.textColor,
                              fontSize: 14.sp,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 10.w,
                        vertical: AppSpacing.xs.h,
                      ),
                      decoration: BoxDecoration(
                        color: statusColor.withValues(alpha: 0.1),
                        borderRadius:
                            BorderRadius.circular(AppSpacing.radiusMd.r),
                        border: Border.all(
                          color: statusColor.withValues(alpha: 0.2),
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
                    SizedBox(width: AppSpacing.sm.w),
                    Icon(
                      Icons.chevron_right_rounded,
                      color: context.textTertiaryColor,
                      size: 22.sp,
                    ),
                  ],
                ),
                SizedBox(height: AppSpacing.md.h),
                Divider(color: context.borderColor.withValues(alpha: 0.3)),
                SizedBox(height: AppSpacing.sm.h),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(Icons.location_on_rounded,
                        color: Colors.red, size: 14.sp),
                    SizedBox(width: 6.w),
                    Expanded(
                      child: Text(
                        locationStr.isEmpty ? 'N/A' : locationStr,
                        style: AppTextStyles.medium.copyWith(
                          color: context.textSecondaryColor,
                          fontSize: 12.sp,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
