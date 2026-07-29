import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../../../../shared/theme/app_colors.dart';
import '../../../../shared/theme/app_text_styles.dart';
import '../../../../shared/theme/app_theme.dart';
import '../../../../domain/entities/scanned_machine_allocation.dart';
import '../../../../routes/app_routes.dart';
import '../../controllers/machine_allocation_controller.dart';
import 'allocation_card_compact_spec_widget.dart';
import 'allocation_card_expanded_form_widget.dart';
import 'allocation_card_header_widget.dart';
import 'allocation_card_info_row_widget.dart';

/// Machine allocation card shown in [BulkAllocationView] list.
class AllocationMachineCard extends StatelessWidget {
  const AllocationMachineCard({
    super.key,
    required this.allocation,
    required this.index,
    required this.controller,
    required this.onRemove,
    required this.onPickLocation,
  });

  final ScannedMachineAllocation allocation;
  final int index;
  final MachineAllocationController controller;
  final VoidCallback onRemove;
  final void Function(ScannedMachineAllocation) onPickLocation;

  bool get _isCurrentlyAllocated =>
      allocation.originalAllocationDateStr.isNotEmpty;

  @override
  Widget build(BuildContext context) {
    final statusText = allocation.isActive ? 'Active' : 'Available';
    final statusColor = allocation.isActive ? AppColors.success : AppColors.info;

    return Obx(() {
      final isExpanded =
          controller.expandedMachineIds.contains(allocation.machineId);
      final hasLocationError =
          controller.showErrors.value && allocation.selectedLocationId.value == 0;

      return Container(
        decoration: BoxDecoration(
          color: hasLocationError
              ? AppColors.error.withValues(alpha: 0.06)
              : context.surfaceColor,
          borderRadius: BorderRadius.circular(20.r),
          border: Border.all(
            color: hasLocationError
                ? AppColors.error.withValues(alpha: 0.65)
                : (isExpanded
                    ? AppColors.primary.withValues(alpha: 0.45)
                    : context.borderColor.withValues(alpha: 0.35)),
            width: hasLocationError ? 2 : (isExpanded ? 1.5 : 1),
          ),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(20.r),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Material(
                color: Colors.transparent,
                child: InkWell(
                  onTap: () => controller.toggleExpand(allocation.machineId),
                  child: Stack(
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          AllocationCardHeader(
                            index: index + 1,
                            machineCode: allocation.machineCode,
                            machineName: allocation.machineName,
                            isExpanded: isExpanded,
                            hasLocationError: hasLocationError,
                            statusText: statusText,
                            statusColor: statusColor,
                            onTapInfo: () => Get.toNamed(
                              AppRoutes.machineDetail,
                              arguments: allocation.toMachineEntity(),
                            ),
                          ),
                          Padding(
                            padding:
                                EdgeInsets.fromLTRB(16.w, 12.h, 16.w, 12.h),
                            child: Column(
                              children: [
                                AllocationCardInfoRow(
                                  icon: Icons.business_rounded,
                                  iconColor: AppColors.primary,
                                  label: 'Company',
                                  value: allocation.companyName,
                                ),
                                SizedBox(height: 10.h),
                                Row(
                                  children: [
                                    Expanded(
                                      child: AllocationCardCompactSpec(
                                        icon: Icons.precision_manufacturing_outlined,
                                        label: 'Type',
                                        value: allocation.machineTypeName,
                                      ),
                                    ),
                                    SizedBox(width: 8.w),
                                    Expanded(
                                      child: AllocationCardCompactSpec(
                                        icon: Icons.category_outlined,
                                        label: 'Category',
                                        value: allocation.machineCategoryName,
                                      ),
                                    ),
                                  ],
                                ),
                                SizedBox(height: 10.h),
                                Row(
                                  children: [
                                    Expanded(
                                      child: AllocationCardCompactSpec(
                                        icon: Icons.qr_code_2_rounded,
                                        label: 'Serial',
                                        value: allocation.machineSerialId,
                                      ),
                                    ),
                                    SizedBox(width: 8.w),
                                    Expanded(
                                      child: AllocationCardCompactSpec(
                                        icon: Icons.calendar_today_rounded,
                                        label: 'Previous Allocation Date',
                                        value: DateFormat('dd MMM, yyyy').format(
                                          allocation.allocationDate.value,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              if (isExpanded)
                Padding(
                  padding: EdgeInsets.fromLTRB(16.w, 0, 16.w, 8.h),
                  child: AllocationCardExpandedForm(
                    allocation: allocation,
                    isCurrentlyAllocated: _isCurrentlyAllocated,
                    onPickLocation: () => onPickLocation(allocation),
                    controller: controller,
                  ),
                ),
              Padding(
                padding: EdgeInsets.fromLTRB(16.w, 0, 16.w, 12.h),
                child: TextButton.icon(
                  onPressed: onRemove,
                  icon: Icon(Icons.delete_outline_rounded,
                      size: 18.sp, color: AppColors.error),
                  label: Text(
                    'Remove from queue',
                    style: AppTextStyles.semiBold.copyWith(
                      color: AppColors.error,
                      fontSize: 13.sp,
                      decoration: TextDecoration.none,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    });
  }
}
