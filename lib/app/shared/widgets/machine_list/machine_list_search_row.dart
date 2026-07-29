import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../core/base/base_machine_list_controller.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_spacing.dart';
import '../../theme/app_text_styles.dart';
import '../../theme/app_theme.dart';
import 'machine_list_config.dart';
import 'machine_list_filter_sheet.dart';

class MachineListSearchRow extends StatelessWidget {
  const MachineListSearchRow({
    super.key,
    required this.controller,
    required this.config,
  });

  final BaseMachineListController controller;
  final MachineListConfig config;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Container(
            height: 48.h,
            decoration: BoxDecoration(
              color: context.fieldBackgroundColor,
              borderRadius: BorderRadius.circular(AppSpacing.radiusLg.r),
              border: Border.all(
                color: context.borderColor.withValues(alpha: 0.5),
              ),
            ),
            padding: EdgeInsets.symmetric(horizontal: AppSpacing.md.w),
            child: Row(
              children: [
                Icon(
                  Icons.search_rounded,
                  color: context.textTertiaryColor,
                  size: 20.sp,
                ),
                SizedBox(width: AppSpacing.sm.w),
                Expanded(
                  child: TextField(
                    controller: controller.searchController,
                    onChanged: controller.onSearchChanged,
                    style: AppTextStyles.regular.copyWith(
                      color: context.textColor,
                      fontSize: 14.sp,
                    ),
                    decoration: InputDecoration(
                      hintText: config.searchHint,
                      hintStyle: AppTextStyles.regular.copyWith(
                        color: context.textTertiaryColor,
                        fontSize: 14.sp,
                      ),
                      border: InputBorder.none,
                      enabledBorder: InputBorder.none,
                      focusedBorder: InputBorder.none,
                      filled: false,
                      contentPadding: EdgeInsets.zero,
                      isDense: true,
                    ),
                  ),
                ),
                Obx(() {
                  if (controller.searchQuery.value.isEmpty) {
                    return const SizedBox.shrink();
                  }
                  return IconButton(
                    icon: Icon(
                      Icons.close_rounded,
                      color: context.textTertiaryColor,
                      size: 20.sp,
                    ),
                    onPressed: controller.clearSearch,
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(),
                  );
                }),
              ],
            ),
          ),
        ),
        SizedBox(width: AppSpacing.md.w),
        GestureDetector(
          onTap: () => showMachineListFilterSheet(
            context,
            controller: controller,
            title: config.filterSheetTitle,
          ),
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              Container(
                height: 48.h,
                width: 48.w,
                decoration: BoxDecoration(
                  color: AppColors.primary.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(AppSpacing.radiusLg.r),
                  border: Border.all(
                    color: AppColors.primary.withValues(alpha: 0.2),
                  ),
                ),
                child: Icon(
                  Icons.filter_list_rounded,
                  color: AppColors.primary,
                  size: 22.sp,
                ),
              ),
              Obx(() {
                if (controller.selectedFilters.isEmpty) {
                  return const SizedBox.shrink();
                }
                return Positioned(
                  top: -4,
                  right: -4,
                  child: Container(
                    padding: EdgeInsets.all(AppSpacing.xs.r),
                    decoration: const BoxDecoration(
                      color: AppColors.error,
                      shape: BoxShape.circle,
                    ),
                    child: Text(
                      '${controller.selectedFilters.length}',
                      style: AppTextStyles.bold.copyWith(
                        color: Colors.white,
                        fontSize: 10.sp,
                      ),
                    ),
                  ),
                );
              }),
            ],
          ),
        ),
      ],
    );
  }
}
