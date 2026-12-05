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
                            padding: EdgeInsets.fromLTRB(16.w, 10.h, 16.w, 10.h),
                            child: Row(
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
                                    label: 'Prev. Allocation date',
                                    value: () {
                                      final raw = allocation.originalAllocationDateStr.trim();
                                      if (raw.isEmpty) return 'Not Set';
                                      final parsed = DateTime.tryParse(raw);
                                      return parsed != null
                                          ? DateFormat('dd MMM, yyyy').format(parsed)
                                          : 'Not Set';
                                    }(),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.fromLTRB(16.w, 0, 16.w, 12.h),
                            child: _CurrentLocationRow(allocation: allocation),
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

// ── Current location row ──────────────────────────────────────────────────────

class _CurrentLocationRow extends StatelessWidget {
  const _CurrentLocationRow({required this.allocation});

  final ScannedMachineAllocation allocation;

  @override
  Widget build(BuildContext context) {
    final hasLocation = allocation.originalLocationName.trim().isNotEmpty;
    final locationText = hasLocation
        ? allocation.originalLocationName.trim()
        : 'Not Allocated';

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
      decoration: BoxDecoration(
        color: hasLocation
            ? AppColors.primary.withValues(alpha: 0.07)
            : context.textTertiaryColor.withValues(alpha: 0.07),
        borderRadius: BorderRadius.circular(10.r),
        border: Border.all(
          color: hasLocation
              ? AppColors.primary.withValues(alpha: 0.18)
              : context.borderColor.withValues(alpha: 0.2),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                hasLocation
                    ? Icons.location_on_rounded
                    : Icons.location_off_rounded,
                size: 13.sp,
                color: hasLocation
                    ? AppColors.primary
                    : context.textTertiaryColor,
              ),
              SizedBox(width: 5.w),
              Text(
                'Current Allocation',
                style: AppTextStyles.regular.copyWith(
                  color: context.textTertiaryColor,
                  fontSize: 10.sp,
                  decoration: TextDecoration.none,
                ),
              ),
            ],
          ),
          SizedBox(height: 3.h),
          Text(
            locationText,
            style: AppTextStyles.semiBold.copyWith(
              color: hasLocation
                  ? AppColors.primary
                  : context.textTertiaryColor,
              fontSize: 13.sp,
              decoration: TextDecoration.none,
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}

