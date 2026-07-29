import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../core/base/base_view.dart';
import '../../../shared/theme/app_colors.dart';
import '../../../shared/theme/app_text_styles.dart';
import '../../../shared/theme/app_theme.dart';
import '../controllers/machine_search_results_controller.dart';

/// Lets the user pick which search/scan results to add to the allocation queue.
class MachineSearchResultsView extends BaseView<MachineSearchResultsController> {
  const MachineSearchResultsView({super.key});

  @override
  bool get wrapWithScaffold => true;

  @override
  PreferredSizeWidget? buildAppBar(BuildContext context) {
    return AppBar(
      title: Text(
        'Select Machines',
        style: AppTextStyles.bold.copyWith(
          color: context.textColor,
          fontSize: 18.sp,
        ),
      ),
      backgroundColor: context.scaffoldColor,
      elevation: 0,
      iconTheme: IconThemeData(color: context.textColor),
      actions: [
        Obx(() {
          final selectable = controller.selectableCount;
          if (selectable == 0) return const SizedBox.shrink();
          return TextButton(
            onPressed: controller.toggleAll,
            child: Text(
              controller.selectedIds.length < selectable
                  ? 'Select All'
                  : 'Clear All',
              style: AppTextStyles.semiBold.copyWith(
                color: AppColors.primary,
                fontSize: 13.sp,
              ),
            ),
          );
        }),
      ],
    );
  }

  @override
  Widget? buildBottomNavigationBar(BuildContext context) {
    return Obx(
      () => SafeArea(
        child: Padding(
          padding: EdgeInsets.fromLTRB(16.w, 8.h, 16.w, 12.h),
          child: SizedBox(
            height: 50.h,
            child: ElevatedButton.icon(
              onPressed: controller.addSelected,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12.r),
                ),
                elevation: 0,
              ),
              icon: Icon(Icons.playlist_add_check_rounded, size: 22.sp),
              label: Text(
                'Add Selected (${controller.selectedIds.length})',
                style: AppTextStyles.bold.copyWith(fontSize: 16.sp),
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget buildView(BuildContext context) {
    return Obx(() {
      final machines = controller.machines;

      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.fromLTRB(16.w, 8.h, 16.w, 0),
            child: Text(
              '${machines.length} result(s) — choose which to allocate',
              style: AppTextStyles.medium.copyWith(
                color: context.textSecondaryColor,
                fontSize: 13.sp,
              ),
            ),
          ),
          SizedBox(height: 8.h),
          Expanded(
            child: ListView.separated(
              padding: EdgeInsets.fromLTRB(16.w, 8.h, 16.w, 100.h),
              itemCount: machines.length,
              separatorBuilder: (_, index) => SizedBox(height: 10.h),
              itemBuilder: (context, index) {
                final machine = machines[index];
                final inQueue = controller.isInQueue(machine.machineId);
                final isSelected =
                    controller.selectedIds.contains(machine.machineId);

                return Material(
                  color: context.surfaceColor,
                  borderRadius: BorderRadius.circular(14.r),
                  child: InkWell(
                    onTap: inQueue
                        ? null
                        : () => controller.toggleMachine(
                              machine.machineId,
                              selected: !isSelected,
                            ),
                    borderRadius: BorderRadius.circular(14.r),
                    child: Container(
                      padding: EdgeInsets.all(14.r),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(14.r),
                        border: Border.all(
                          color: isSelected
                              ? AppColors.primary.withValues(alpha: 0.5)
                              : context.borderColor.withValues(alpha: 0.4),
                        ),
                      ),
                      child: Row(
                        children: [
                          Checkbox(
                            value: inQueue ? false : isSelected,
                            onChanged: inQueue
                                ? null
                                : (v) => controller.toggleMachine(
                                      machine.machineId,
                                      selected: v,
                                    ),
                            activeColor: AppColors.primary,
                          ),
                          SizedBox(width: 8.w),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  machine.machineCode,
                                  style: AppTextStyles.bold.copyWith(
                                    color: context.textColor,
                                    fontSize: 14.sp,
                                  ),
                                ),
                                SizedBox(height: 4.h),
                                Text(
                                  machine.machineName,
                                  style: AppTextStyles.medium.copyWith(
                                    color: context.textSecondaryColor,
                                    fontSize: 12.sp,
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                SizedBox(height: 2.h),
                                Text(
                                  '${machine.companyName} · ${machine.machineTypeName}',
                                  style: AppTextStyles.regular.copyWith(
                                    color: context.textTertiaryColor,
                                    fontSize: 11.sp,
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ],
                            ),
                          ),
                          if (inQueue)
                            Container(
                              padding: EdgeInsets.symmetric(
                                horizontal: 8.w,
                                vertical: 4.h,
                              ),
                              decoration: BoxDecoration(
                                color: context.textTertiaryColor
                                    .withValues(alpha: 0.15),
                                borderRadius: BorderRadius.circular(6.r),
                              ),
                              child: Text(
                                'In queue',
                                style: AppTextStyles.medium.copyWith(
                                  color: context.textSecondaryColor,
                                  fontSize: 10.sp,
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      );
    });
  }
}
