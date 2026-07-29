import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../../../../shared/theme/app_colors.dart';
import '../../../../shared/theme/app_text_styles.dart';
import '../../../../shared/theme/app_theme.dart';
import '../../controllers/machine_allocation_controller.dart';

class BulkAllocationBatchSettings extends StatelessWidget {
  const BulkAllocationBatchSettings({
    super.key,
    required this.controller,
    required this.onPickLocation,
    required this.onPickDate,
  });

  final MachineAllocationController controller;
  final VoidCallback onPickLocation;
  final VoidCallback onPickDate;

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final isOpen = controller.isBatchSettingsOpen.value;
      final count = controller.scannedAllocations.length;
      final isSaving = controller.isSubmitting.value;

      return AnimatedSize(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
        alignment: Alignment.topCenter,
        child: Container(
          margin: EdgeInsets.fromLTRB(16.w, 12.h, 16.w, 4.h),
          decoration: BoxDecoration(
            color: context.surfaceColor,
            borderRadius: BorderRadius.circular(16.r),
            border: Border.all(
              color: isOpen
                  ? AppColors.primary.withValues(alpha: 0.3)
                  : context.borderColor.withValues(alpha: 0.2),
              width: isOpen ? 1.5 : 1,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.03),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Header
              InkWell(
                onTap: controller.toggleBatchSettings,
                borderRadius: BorderRadius.circular(16.r),
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
                  child: Row(
                    children: [
                      Container(
                        padding: EdgeInsets.all(8.r),
                        decoration: BoxDecoration(
                           color: AppColors.primary.withValues(alpha: 0.1),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          Icons.auto_awesome_rounded,
                          color: AppColors.primary,
                          size: 18.sp,
                        ),
                      ),
                      SizedBox(width: 12.w),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Batch Allocation Settings',
                              style: AppTextStyles.bold.copyWith(
                                color: context.textColor,
                                fontSize: 14.sp,
                              ),
                            ),
                            SizedBox(height: 2.h),
                            Text(
                              isOpen
                                  ? 'Configure once, apply to all items'
                                  : 'Tap to apply one location/date/remarks to all',
                              style: AppTextStyles.regular.copyWith(
                                color: context.textSecondaryColor,
                                fontSize: 11.sp,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Icon(
                        isOpen ? Icons.keyboard_arrow_up_rounded : Icons.keyboard_arrow_down_rounded,
                        color: context.textTertiaryColor,
                        size: 24.sp,
                      ),
                    ],
                  ),
                ),
              ),
              if (isOpen) ...[
                Divider(color: context.borderColor.withValues(alpha: 0.15)),
                Padding(
                  padding: EdgeInsets.fromLTRB(16.w, 12.h, 16.w, 16.h),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      // Location Picker
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Apply Location',
                            style: AppTextStyles.bold.copyWith(
                              color: context.textColor,
                              fontSize: 12.sp,
                            ),
                          ),
                          SizedBox(height: 6.h),
                          Obx(() => _buildPickerField(
                                context: context,
                                icon: Icons.location_on_rounded,
                                value: controller.batchLocationId.value != 0
                                    ? controller.batchLocationName.value
                                    : 'Select Location',
                                isSelected: controller.batchLocationId.value != 0,
                                onTap: onPickLocation,
                                onClear: controller.batchLocationId.value != 0
                                    ? () {
                                        controller.batchLocationId.value = 0;
                                        controller.batchLocationName.value = '';
                                      }
                                    : null,
                              )),
                        ],
                      ),
                      SizedBox(height: 12.h),
                      // Date Picker
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Apply Date',
                            style: AppTextStyles.bold.copyWith(
                              color: context.textColor,
                              fontSize: 12.sp,
                            ),
                          ),
                          SizedBox(height: 6.h),
                          Obx(() => _buildPickerField(
                                context: context,
                                icon: Icons.calendar_month_rounded,
                                value: controller.batchAllocationDate.value != null
                                    ? DateFormat('dd MMM, yyyy')
                                        .format(controller.batchAllocationDate.value!)
                                    : 'Select Date',
                                isSelected: controller.batchAllocationDate.value != null,
                                onTap: onPickDate,
                                onClear: controller.batchAllocationDate.value != null
                                    ? () => controller.batchAllocationDate.value = null
                                    : null,
                              )),
                        ],
                      ),
                      SizedBox(height: 16.h),
                      // Action Buttons
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          TextButton.icon(
                            onPressed: isSaving ? null : controller.clearBatchSettings,
                            icon: Icon(Icons.refresh_rounded, size: 16.sp, color: isSaving ? AppColors.grey500.withValues(alpha: 0.5) : AppColors.grey500),
                            label: Text(
                              'Reset',
                              style: AppTextStyles.medium.copyWith(
                                color: isSaving ? AppColors.grey500.withValues(alpha: 0.5) : AppColors.grey500,
                                fontSize: 13.sp,
                              ),
                            ),
                          ),
                          SizedBox(width: 8.w),
                          ElevatedButton.icon(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.primary,
                              foregroundColor: Colors.white,
                              disabledBackgroundColor: AppColors.primary.withValues(alpha: 0.5),
                              elevation: 0,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10.r),
                              ),
                              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
                            ),
                            onPressed: isSaving ? null : controller.applyBatchSettings,
                            icon: Icon(Icons.done_all_rounded, size: 16.sp, color: Colors.white),
                            label: Text(
                              'Apply to All ($count)',
                              style: AppTextStyles.bold.copyWith(
                                color: Colors.white,
                                fontSize: 13.sp,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ],
          ),
        ),
      );
    });
  }

  Widget _buildPickerField({
    required BuildContext context,
    required IconData icon,
    required String value,
    required bool isSelected,
    required VoidCallback onTap,
    VoidCallback? onClear,
  }) {
    return Material(
      color: context.fieldBackgroundColor,
      borderRadius: BorderRadius.circular(10.r),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(10.r),
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 12.h),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10.r),
            border: Border.all(
              color: isSelected
                  ? AppColors.primary.withValues(alpha: 0.4)
                  : context.borderColor.withValues(alpha: 0.25),
            ),
          ),
          child: Row(
            children: [
              Icon(
                icon,
                color: isSelected ? AppColors.primary : context.textTertiaryColor,
                size: 16.sp,
              ),
              SizedBox(width: 8.w),
              Expanded(
                child: Text(
                  value,
                  style: (isSelected ? AppTextStyles.semiBold : AppTextStyles.regular).copyWith(
                    color: isSelected ? context.textColor : context.textTertiaryColor,
                    fontSize: 12.sp,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              if (onClear != null)
                GestureDetector(
                  onTap: onClear,
                  child: Padding(
                    padding: EdgeInsets.all(4.r),
                    child: Icon(
                      Icons.close_rounded,
                      color: context.textTertiaryColor,
                      size: 16.sp,
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
