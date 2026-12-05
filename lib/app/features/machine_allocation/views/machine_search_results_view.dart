import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../core/base/base_view.dart';
import '../../../domain/entities/scanned_machine_allocation.dart';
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
          final filtered = controller.filteredMachines;
          final filteredSelectable = filtered
              .where((m) => !controller.isInQueue(m.machineId))
              .map((m) => m.machineId)
              .toSet();

          if (filteredSelectable.isEmpty) return const SizedBox.shrink();

          final allSelected =
              filteredSelectable.every(controller.selectedIds.contains);

          return TextButton(
            onPressed: controller.toggleAll,
            child: Text(
              allSelected ? 'Clear All' : 'Select All',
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
    return Obx(() {
      final newlySelected = controller.newlySelectedCount;
      final queueCount = controller.queueCount;

      String buttonText;
      IconData buttonIcon;

      if (newlySelected > 0) {
        buttonText = 'Add Selected ($newlySelected)';
        buttonIcon = Icons.playlist_add_check_rounded;
      } else if (queueCount > 0) {
        buttonText = 'Go to Allocation Queue ($queueCount)';
        buttonIcon = Icons.arrow_forward_rounded;
      } else {
        buttonText = 'Add Selected (0)';
        buttonIcon = Icons.playlist_add_check_rounded;
      }

      return SafeArea(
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
              icon: Icon(buttonIcon, size: 22.sp),
              label: Text(
                buttonText,
                style: AppTextStyles.bold.copyWith(fontSize: 16.sp),
              ),
            ),
          ),
        ),
      );
    });
  }

  @override
  Widget buildView(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // ── Search bar ──────────────────────────────────────────────────────
        Padding(
          padding: EdgeInsets.fromLTRB(16.w, 10.h, 16.w, 0),
          child: TextField(
            controller: controller.searchTextController,
            style: AppTextStyles.regular.copyWith(
              color: context.textColor,
              fontSize: 14.sp,
            ),
            decoration: InputDecoration(
              hintText: 'Search by code, name, or location…',
              hintStyle: AppTextStyles.regular.copyWith(
                color: context.textTertiaryColor,
                fontSize: 14.sp,
              ),
              prefixIcon: Icon(
                Icons.search_rounded,
                color: context.textTertiaryColor,
                size: 20.sp,
              ),
              suffixIcon: Obx(
                () => controller.searchQuery.value.isEmpty
                    ? const SizedBox.shrink()
                    : IconButton(
                        icon: Icon(
                          Icons.close_rounded,
                          color: context.textTertiaryColor,
                          size: 18.sp,
                        ),
                        onPressed: () {
                          controller.searchTextController.clear();
                        },
                      ),
              ),
              filled: true,
              fillColor: context.fieldBackgroundColor,
              contentPadding:
                  EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12.r),
                borderSide: BorderSide(
                  color: context.borderColor.withValues(alpha: 0.3),
                ),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12.r),
                borderSide: BorderSide(
                  color: context.borderColor.withValues(alpha: 0.3),
                ),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12.r),
                borderSide: const BorderSide(
                  color: AppColors.primary,
                  width: 1.5,
                ),
              ),
            ),
          ),
        ),

        // ── Result count ────────────────────────────────────────────────────
        Obx(() {
          final total = controller.machines.length;
          final shown = controller.filteredMachines.length;
          final countText = controller.searchQuery.value.isEmpty
              ? '$total machine(s) — choose which to allocate'
              : '$shown of $total result(s) match';

          return Padding(
            padding: EdgeInsets.fromLTRB(16.w, 10.h, 16.w, 0),
            child: Text(
              countText,
              style: AppTextStyles.medium.copyWith(
                color: context.textSecondaryColor,
                fontSize: 13.sp,
              ),
            ),
          );
        }),

        SizedBox(height: 8.h),

        // ── List ─────────────────────────────────────────────────────────────
        Expanded(
          child: Obx(() {
            final machines = controller.filteredMachines;

            if (machines.isEmpty) {
              return Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.search_off_rounded,
                      size: 52.sp,
                      color: context.textTertiaryColor,
                    ),
                    SizedBox(height: 12.h),
                    Text(
                      'No machines match your search',
                      style: AppTextStyles.medium.copyWith(
                        color: context.textSecondaryColor,
                        fontSize: 14.sp,
                      ),
                    ),
                  ],
                ),
              );
            }

            return ListView.separated(
              padding: EdgeInsets.fromLTRB(16.w, 4.h, 16.w, 100.h),
              itemCount: machines.length,
              separatorBuilder: (ctx, i) => SizedBox(height: 10.h),
              itemBuilder: (context, index) {
                final machine = machines[index];
                return _MachineSelectionCard(
                  machine: machine,
                  controller: controller,
                );
              },
            );
          }),
        ),
      ],
    );
  }
}

// ── Card widget ────────────────────────────────────────────────────────────────

class _MachineSelectionCard extends StatelessWidget {
  const _MachineSelectionCard({
    required this.machine,
    required this.controller,
  });

  final ScannedMachineAllocation machine;
  final MachineSearchResultsController controller;

  @override
  Widget build(BuildContext context) {
    final inQueue = controller.isInQueue(machine.machineId);

    final bool hasLocation = machine.originalLocationName.trim().isNotEmpty;
    final String locationText = hasLocation
        ? machine.originalLocationName.trim()
        : 'Not Allocated';

    return Obx(() {
      final isSelected = controller.selectedIds.contains(machine.machineId);

      final borderColor = inQueue
          ? context.borderColor.withValues(alpha: 0.25)
          : isSelected
              ? AppColors.primary.withValues(alpha: 0.6)
              : context.borderColor.withValues(alpha: 0.35);

      final bgColor = isSelected && !inQueue
          ? AppColors.primary.withValues(alpha: 0.04)
          : context.surfaceColor;

      return Material(
        color: bgColor,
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
            padding: EdgeInsets.fromLTRB(12.w, 12.h, 14.w, 12.h),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(14.r),
              border: Border.all(
                color: borderColor,
                width: isSelected && !inQueue ? 1.5 : 1,
              ),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // ── Checkbox ─────────────────────────────────────
                Padding(
                  padding: EdgeInsets.only(top: 1.h),
                  child: SizedBox(
                    width: 24.w,
                    height: 24.w,
                    child: Checkbox(
                      value: inQueue ? false : isSelected,
                      onChanged: inQueue
                          ? null
                          : (v) => controller.toggleMachine(
                                machine.machineId,
                                selected: v,
                              ),
                      activeColor: AppColors.primary,
                      side: BorderSide(
                        color: inQueue
                            ? context.textTertiaryColor
                            : context.borderColor,
                        width: 1.5,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(5.r),
                      ),
                      visualDensity: VisualDensity.compact,
                      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    ),
                  ),
                ),
                SizedBox(width: 12.w),

                // ── Main content ──────────────────────────────────
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Machine code + In queue badge
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Text(
                              machine.machineCode,
                              style: AppTextStyles.bold.copyWith(
                                color: inQueue
                                    ? context.textTertiaryColor
                                    : isSelected
                                        ? AppColors.primary
                                        : context.textColor,
                                fontSize: 14.sp,
                              ),
                            ),
                          ),
                          if (inQueue)
                            Container(
                              padding: EdgeInsets.symmetric(
                                horizontal: 8.w,
                                vertical: 3.h,
                              ),
                              decoration: BoxDecoration(
                                color: context.textTertiaryColor
                                    .withValues(alpha: 0.12),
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

                      SizedBox(height: 3.h),

                      // Machine name
                      Text(
                        machine.machineName.isEmpty
                            ? 'Unnamed machine'
                            : machine.machineName,
                        style: AppTextStyles.medium.copyWith(
                          color: inQueue
                              ? context.textTertiaryColor
                              : context.textSecondaryColor,
                          fontSize: 12.sp,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),

                      SizedBox(height: 2.h),

                      // Company · Type
                      Text(
                        '${machine.companyName} · ${machine.machineTypeName}',
                        style: AppTextStyles.regular.copyWith(
                          color: context.textTertiaryColor,
                          fontSize: 11.sp,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),

                      SizedBox(height: 8.h),

                      // ── Current Location ─────────────────────────────
                      Container(
                        width: double.infinity,
                        padding: EdgeInsets.symmetric(
                          horizontal: 10.w,
                          vertical: 6.h,
                        ),
                        decoration: BoxDecoration(
                          color: hasLocation
                              ? AppColors.primary.withValues(alpha: 0.08)
                              : context.textTertiaryColor
                                  .withValues(alpha: 0.08),
                          borderRadius: BorderRadius.circular(8.r),
                          border: Border.all(
                            color: hasLocation
                                ? AppColors.primary.withValues(alpha: 0.2)
                                : context.borderColor.withValues(alpha: 0.2),
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  hasLocation
                                      ? Icons.location_on_rounded
                                      : Icons.location_off_rounded,
                                  size: 12.sp,
                                  color: hasLocation
                                      ? AppColors.primary
                                      : context.textTertiaryColor,
                                ),
                                SizedBox(width: 4.w),
                                Text(
                                  'Allocated Location',
                                  style: AppTextStyles.regular.copyWith(
                                    color: context.textTertiaryColor,
                                    fontSize: 10.sp,
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 2.h),
                            Text(
                              locationText,
                              style: AppTextStyles.semiBold.copyWith(
                                color: hasLocation
                                    ? AppColors.primary
                                    : context.textTertiaryColor,
                                fontSize: 12.sp,
                              ),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    });
  }
}
