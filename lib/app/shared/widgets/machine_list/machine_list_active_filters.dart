import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../core/base/base_machine_list_controller.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_spacing.dart';
import '../../theme/app_text_styles.dart';
import 'machine_list_filter_labels.dart';

class MachineListActiveFilters extends StatelessWidget {
  const MachineListActiveFilters({super.key, required this.controller});

  final BaseMachineListController controller;

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (controller.selectedFilters.isEmpty) {
        return const SizedBox.shrink();
      }
      return SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        child: Row(
          children: controller.selectedFilters.entries.map((entry) {
            final filterName = machineListFilterDisplayName(entry.key);
            final displayValue = machineListOptionName(
              entry.key,
              entry.value,
              controller.filterOptions,
            );
            return Padding(
              padding: EdgeInsets.only(right: AppSpacing.sm.w),
              child: Chip(
                label: Text(
                  '$filterName: $displayValue',
                  style: AppTextStyles.medium.copyWith(
                    color: AppColors.primary,
                    fontSize: 11.sp,
                  ),
                ),
                deleteIcon: Icon(
                  Icons.close_rounded,
                  size: 14.sp,
                  color: AppColors.primary,
                ),
                onDeleted: () => controller.applyFilter(entry.key, null),
                backgroundColor: AppColors.primary.withValues(alpha: 0.1),
                side: BorderSide.none,
                padding: EdgeInsets.zero,
                labelPadding: EdgeInsets.symmetric(horizontal: AppSpacing.sm.w),
              ),
            );
          }).toList(),
        ),
      );
    });
  }
}
