import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../shared/theme/app_colors.dart';
import '../../../../shared/theme/app_text_styles.dart';
import '../../../../shared/theme/app_theme.dart';
import '../../controllers/machine_allocation_controller.dart';
import 'allocation_speed_dial.dart';

class BulkAllocationAppBar extends StatelessWidget implements PreferredSizeWidget {
  const BulkAllocationAppBar({super.key, required this.controller});

  final MachineAllocationController controller;

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.passthrough,
      children: [
        AppBar(
          title: Text(
            'Allocate Machines',
            style: AppTextStyles.bold.copyWith(
              color: context.textColor,
              fontSize: 18.sp,
              decoration: TextDecoration.none,
            ),
          ),
          backgroundColor: context.scaffoldColor,
          elevation: 0,
          iconTheme: IconThemeData(color: context.textColor),
          actions: [
            Obx(
              () => controller.scannedAllocations.isEmpty
                  ? const SizedBox.shrink()
                  : TextButton(
                      onPressed: () => _showClearQueueDialog(context),
                      child: Text(
                        'Clear All',
                        style: AppTextStyles.bold.copyWith(
                          color: AppColors.error,
                          fontSize: 14.sp,
                          decoration: TextDecoration.none,
                        ),
                      ),
                    ),
            ),
          ],
        ),
        Obx(
          () => Positioned.fill(
            child: AllocationFabDimLayer(
              visible: controller.isFabOpen.value,
            ),
          ),
        ),
      ],
    );
  }

  void _showClearQueueDialog(BuildContext context) {
    Get.dialog(
      AlertDialog(
        title: Text(
          'Clear Queue',
          style: AppTextStyles.bold.copyWith(color: Colors.black87),
        ),
        content: Text(
          'Are you sure you want to clear all scanned machines?',
          style: AppTextStyles.medium.copyWith(color: Colors.black54),
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: Text(
              'Cancel',
              style: AppTextStyles.semiBold.copyWith(color: Colors.grey),
            ),
          ),
          TextButton(
            onPressed: () {
              controller.scannedAllocations.clear();
              Get.back();
              Get.back();
            },
            child: Text(
              'Clear All',
              style: AppTextStyles.bold.copyWith(color: AppColors.error),
            ),
          ),
        ],
      ),
    );
  }
}
