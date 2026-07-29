import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../shared/theme/app_text_styles.dart';
import '../../../../shared/theme/app_theme.dart';
import '../../controllers/filter_allocation_controller.dart';
import '../../controllers/machine_allocation_controller.dart';
import 'filter_dropdown_field.dart';
import 'filter_serial_field.dart';

class FilterFormCard extends StatelessWidget {
  const FilterFormCard({
    super.key,
    required this.filterController,
    required this.allocationController,
    required this.onPickOption,
  });

  final FilterAllocationController filterController;
  final MachineAllocationController allocationController;
  final void Function(
    BuildContext context, {
    required String filterKey,
    required String title,
    required IconData icon,
  }) onPickOption;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: context.surfaceColor,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: context.borderColor.withValues(alpha: 0.4)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(
              alpha: context.isDark ? 0.2 : 0.04,
            ),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Filter Machines',
            style: AppTextStyles.bold.copyWith(
              color: context.textColor,
              fontSize: 16.sp,
            ),
          ),
          SizedBox(height: 4.h),
          Text(
            'Select any combination of criteria, then search.',
            style: AppTextStyles.medium.copyWith(
              color: context.textSecondaryColor,
              fontSize: 13.sp,
            ),
          ),
          SizedBox(height: 16.h),
          ...FilterAllocationController.dropdownFields.map((field) {
            return Padding(
              padding: EdgeInsets.only(bottom: 12.h),
              child: Obx(() {
                final displayName =
                    filterController.displayNameForKey(field.key);
                return FilterDropdownField(
                  label: field.label,
                  value: displayName,
                  hint: 'Select ${field.label}',
                  onTap: allocationController.filterOptions.isEmpty
                      ? null
                      : () => onPickOption(
                            context,
                            filterKey: field.key,
                            title: field.label,
                            icon: field.icon,
                          ),
                  onClear: displayName != null
                      ? () => filterController.setSelectedIdForKey(
                            field.key,
                            null,
                          )
                      : null,
                );
              }),
            );
          }),
          FilterSerialField(
            label: 'Machine Serial No',
            controller: filterController.serialController,
            hint: 'Enter serial number',
          ),
        ],
      ),
    );
  }
}
