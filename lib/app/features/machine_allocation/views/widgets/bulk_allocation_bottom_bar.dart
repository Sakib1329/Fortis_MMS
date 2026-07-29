import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../shared/theme/app_colors.dart';
import '../../../../shared/theme/app_text_styles.dart';
import '../../../../shared/theme/app_theme.dart';
import '../../../../core/utils/app_toaster.dart';
import '../../../../routes/app_routes.dart';
import '../../controllers/machine_allocation_controller.dart';
import 'allocation_machine_list.dart';

class BulkAllocationBottomBar extends StatelessWidget {
  const BulkAllocationBottomBar({super.key, required this.controller});

  final MachineAllocationController controller;

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final isSavingAll = controller.isSubmitting.value &&
          controller.submittingMachineId.value == -1;
      final isAnySaving = controller.isSubmitting.value;
      final count = controller.scannedAllocations.length;

      return Container(
        padding: EdgeInsets.only(
          left: 20.w,
          right: 20.w,
          top: 16.h,
          bottom: MediaQuery.paddingOf(context).bottom > 0
              ? MediaQuery.paddingOf(context).bottom
              : 16.h,
        ),
        decoration: BoxDecoration(
          color: context.surfaceColor,
          border: Border(
            top: BorderSide(color: context.borderColor.withValues(alpha: 0.5)),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.06),
              blurRadius: 12,
              offset: const Offset(0, -4),
            ),
          ],
        ),
        child: SizedBox(
          width: double.infinity,
          height: 52.h,
          child: ElevatedButton.icon(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              foregroundColor: Colors.white,
              disabledBackgroundColor: AppColors.primary.withValues(alpha: 0.5),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12.r),
              ),
              elevation: 0,
            ),
            onPressed: isAnySaving ? null : () => _onSave(context),
            icon: isSavingAll
                ? SizedBox(
                    width: 22.w,
                    height: 22.w,
                    child: const CircularProgressIndicator(
                      strokeWidth: 2.5,
                      color: Colors.white,
                    ),
                  )
                : const Icon(Icons.save_rounded, color: Colors.white),
            label: Text(
              isSavingAll
                  ? 'Saving…'
                  : 'Save $count Allocation${count == 1 ? '' : 's'}',
              style: AppTextStyles.bold.copyWith(
                fontSize: 16.sp,
                color: Colors.white,
                decoration: TextDecoration.none,
              ),
            ),
          ),
        ),
      );
    });
  }

  Future<void> _onSave(BuildContext context) async {
    final firstInvalidId = controller.validateLocationsBeforeSubmit();
    if (firstInvalidId != null) {
      controller.expandedMachineIds.add(firstInvalidId);
      AllocationMachineList.scrollToMachine(firstInvalidId);
      final alloc = controller.scannedAllocations.firstWhere(
        (a) => a.machineId == firstInvalidId,
      );
      AppToaster.showWarning(
        'Assign a location for ${alloc.machineCode} before saving.',
        title: 'Location Required',
      );
      return;
    }

    final result = await controller.submitAllocations();

    if (result.failCount == 0 && result.successCount > 0) {
      Get.until((route) => route.settings.name == AppRoutes.home);
      AppToaster.showSuccess(
        '${result.successCount} allocation(s) saved successfully.',
      );
    }
  }
}
