import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../../../../domain/entities/scanned_machine_allocation.dart';
import '../../../../shared/theme/app_colors.dart';
import '../../../../shared/theme/app_text_styles.dart';
import '../../../../shared/theme/app_theme.dart';
import '../../controllers/machine_allocation_controller.dart';
import 'allocation_card_form_field_button_widget.dart';

class AllocationCardExpandedForm extends StatelessWidget {
  const AllocationCardExpandedForm({
    super.key,
    required this.allocation,
    required this.isCurrentlyAllocated,
    required this.onPickLocation,
    required this.controller,
  });

  final ScannedMachineAllocation allocation;
  final bool isCurrentlyAllocated;
  final VoidCallback onPickLocation;
  final MachineAllocationController controller;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Divider(color: context.borderColor.withValues(alpha: 0.3)),
        SizedBox(height: 12.h),
        if (isCurrentlyAllocated) ...[
          Container(
            width: double.infinity,
            padding: EdgeInsets.all(12.r),
            decoration: BoxDecoration(
              color: AppColors.info.withValues(alpha: 0.08),
              borderRadius: BorderRadius.circular(12.r),
              border: Border.all(color: AppColors.info.withValues(alpha: 0.2)),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.history_rounded, color: AppColors.info, size: 18.sp),
                SizedBox(width: 10.w),
                Expanded(
                  child: Text(
                    allocation.originalLocationName.isEmpty
                        ? 'No location'
                        : allocation.originalLocationName,
                    style: AppTextStyles.medium.copyWith(
                      color: context.textSecondaryColor,
                      fontSize: 11.sp,
                      decoration: TextDecoration.none,
                    ),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 14.h),
        ],
        Text(
          isCurrentlyAllocated ? 'New location' : 'Assign location',
          style: AppTextStyles.bold.copyWith(
            color: context.textColor,
            fontSize: 13.sp,
            decoration: TextDecoration.none,
          ),
        ),
        SizedBox(height: 8.h),
        Obx(
          () => AllocationCardFormFieldButton(
            icon: Icons.location_on_rounded,
            value: allocation.selectedLocationId.value != 0
                ? allocation.selectedLocationName.value
                : 'Tap to select location',
            isPlaceholder: allocation.selectedLocationId.value == 0,
            onTap: onPickLocation,
          ),
        ),
        SizedBox(height: 14.h),
        Text(
          'Assign Allocation date',
          style: AppTextStyles.bold.copyWith(
            color: context.textColor,
            fontSize: 13.sp,
            decoration: TextDecoration.none,
          ),
        ),
        SizedBox(height: 8.h),
        Obx(
          () => AllocationCardFormFieldButton(
            icon: Icons.calendar_month_rounded,
            value: DateFormat('dd MMM, yyyy')
                .format(allocation.allocationDate.value),
            isPlaceholder: false,
            onTap: () => pickAllocationDate(context, allocation),
          ),
        ),
        SizedBox(height: 14.h),
        Text(
          'Remarks',
          style: AppTextStyles.bold.copyWith(
            color: context.textColor,
            fontSize: 13.sp,
            decoration: TextDecoration.none,
          ),
        ),
        SizedBox(height: 8.h),
        TextFormField(
          initialValue: allocation.remarks.value,
          onChanged: (val) => allocation.remarks.value = val,
          style: AppTextStyles.regular.copyWith(
            color: context.textColor,
            fontSize: 14.sp,
            decoration: TextDecoration.none,
          ),
          maxLines: 2,
          decoration: InputDecoration(
            hintText: 'Optional notes for this allocation…',
            hintStyle: AppTextStyles.regular.copyWith(
              color: context.textTertiaryColor,
              fontSize: 13.sp,
            ),
            contentPadding: EdgeInsets.all(14.r),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.r),
            ),
            filled: true,
            fillColor: context.fieldBackgroundColor,
          ),
        ),
        SizedBox(height: 16.h),
        Obx(() {
          final isSavingThis = controller.isSubmitting.value &&
              controller.submittingMachineId.value == allocation.machineId;
          final isAnySaving = controller.isSubmitting.value;

          return SizedBox(
            width: double.infinity,
            height: 44.h,
            child: ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: Colors.white,
                disabledBackgroundColor: AppColors.primary.withValues(alpha: 0.5),
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12.r),
                ),
              ),
              onPressed: isAnySaving ? null : () => controller.submitSingleAllocation(allocation),
              icon: isSavingThis
                  ? SizedBox(
                      width: 18.w,
                      height: 18.w,
                      child: const CircularProgressIndicator(
                        strokeWidth: 2,
                        color: Colors.white,
                      ),
                    )
                  : Icon(Icons.check_circle_outline_rounded, size: 18.sp, color: Colors.white),
              label: Text(
                isSavingThis ? 'Allocating…' : 'Allocate This Machine',
                style: AppTextStyles.bold.copyWith(
                  fontSize: 14.sp,
                  color: Colors.white,
                ),
              ),
            ),
          );
        }),
        SizedBox(height: 8.h),
      ],
    );
  }

  static Future<void> pickAllocationDate(
    BuildContext context,
    ScannedMachineAllocation allocation,
  ) async {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final initial = allocation.allocationDate.value.isAfter(today)
        ? today
        : allocation.allocationDate.value;
    final picked = await showDatePicker(
      context: context,
      initialDate: initial,
      firstDate: DateTime(2000),
      lastDate: today,
      builder: (context, child) => Theme(
        data: Theme.of(context).copyWith(
          colorScheme: const ColorScheme.light(
            primary: AppColors.primary,
            onPrimary: Colors.white,
            onSurface: Colors.black87,
          ),
        ),
        child: child!,
      ),
    );
    if (picked != null) allocation.allocationDate.value = picked;
  }
}
