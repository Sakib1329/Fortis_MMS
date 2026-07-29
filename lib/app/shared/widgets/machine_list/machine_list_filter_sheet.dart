import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../core/base/base_machine_list_controller.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_spacing.dart';
import '../../theme/app_text_styles.dart';
import '../../theme/app_theme.dart';
import 'machine_list_filter_labels.dart';

void showMachineListFilterSheet(
  BuildContext context, {
  required BaseMachineListController controller,
  required String title,
}) {
  if (controller.filterOptions.isEmpty) {
    Get.snackbar('Hold on', 'Filter options are still loading...');
    return;
  }

  final tempFilters = Map<String, String>.from(controller.selectedFilters);

  Get.bottomSheet(
    StatefulBuilder(
      builder: (context, setState) {
        return Container(
          decoration: BoxDecoration(
            color: context.scaffoldColor,
            borderRadius: BorderRadius.vertical(
              top: Radius.circular(AppSpacing.radiusXl.r),
            ),
          ),
          child: Column(
            children: [
              SizedBox(height: AppSpacing.md.h),
              Center(
                child: Container(
                  width: 40.w,
                  height: 4.h,
                  decoration: BoxDecoration(
                    color: context.borderColor.withValues(alpha: 0.5),
                    borderRadius: BorderRadius.circular(2.r),
                  ),
                ),
              ),
              SizedBox(height: AppSpacing.sm.h),
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: AppSpacing.base.w,
                  vertical: AppSpacing.sm.h,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      title,
                      style: AppTextStyles.bold.copyWith(
                        fontSize: 18.sp,
                        color: context.textColor,
                      ),
                    ),
                    TextButton(
                      onPressed: () {
                        tempFilters.clear();
                        setState(() {});
                      },
                      child: Text(
                        'Reset',
                        style: AppTextStyles.medium.copyWith(
                          color: AppColors.error,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Divider(color: context.borderColor.withValues(alpha: 0.2)),
              Expanded(
                child: ListView(
                  padding: EdgeInsets.all(AppSpacing.base.r),
                  physics: const BouncingScrollPhysics(),
                  children: controller.filterOptions.entries.map((entry) {
                    return Padding(
                      padding: EdgeInsets.only(bottom: AppSpacing.base.h),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            machineListFilterDisplayName(entry.key),
                            style: AppTextStyles.semiBold.copyWith(
                              fontSize: 14.sp,
                              color: context.textColor,
                            ),
                          ),
                          SizedBox(height: AppSpacing.sm.h),
                          Wrap(
                            spacing: AppSpacing.sm.w,
                            runSpacing: AppSpacing.sm.h,
                            children: entry.value.map((option) {
                              final id = option.id.toString();
                              final isSelected = tempFilters[entry.key] == id;
                              return ChoiceChip(
                                label: Text(option.name),
                                selected: isSelected,
                                onSelected: (selected) {
                                  setState(() {
                                    if (selected) {
                                      tempFilters[entry.key] = id;
                                    } else {
                                      tempFilters.remove(entry.key);
                                    }
                                  });
                                },
                                selectedColor:
                                    AppColors.primary.withValues(alpha: 0.15),
                                backgroundColor: context.fieldBackgroundColor,
                                labelStyle: AppTextStyles.medium.copyWith(
                                  color: isSelected
                                      ? AppColors.primary
                                      : context.textSecondaryColor,
                                  fontSize: 12.sp,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(
                                    AppSpacing.radiusMd.r,
                                  ),
                                  side: BorderSide(
                                    color: isSelected
                                        ? AppColors.primary
                                        : context.borderColor.withValues(
                                            alpha: 0.5,
                                          ),
                                  ),
                                ),
                                showCheckmark: false,
                              );
                            }).toList(),
                          ),
                        ],
                      ),
                    );
                  }).toList(),
                ),
              ),
              Padding(
                padding: EdgeInsets.all(AppSpacing.base.r),
                child: SizedBox(
                  width: double.infinity,
                  height: 50.h,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius:
                            BorderRadius.circular(AppSpacing.radiusLg.r),
                      ),
                    ),
                    onPressed: () {
                      controller.selectedFilters.assignAll(tempFilters);
                      controller.fetchMachines(isRefresh: true);
                      Get.back();
                    },
                    child: Text(
                      'Apply Filters',
                      style: AppTextStyles.bold.copyWith(fontSize: 16.sp),
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    ),
    isScrollControlled: true,
    ignoreSafeArea: false,
  );
}
