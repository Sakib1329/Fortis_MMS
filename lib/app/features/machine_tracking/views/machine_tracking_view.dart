import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';

import '../../../core/base/base_view.dart';
import '../../../shared/theme/app_colors.dart';
import '../../../shared/theme/app_text_styles.dart';
import '../../../shared/theme/app_theme.dart';
import '../../../shared/widgets/app_snackbar.dart';
import '../../machine_allocation/views/widgets/filter_dropdown_field.dart';
import '../../machine_allocation/views/widgets/filter_serial_field.dart';
import '../../machine_allocation/views/widgets/filter_option_bottom_sheet.dart';
import '../controllers/machine_tracking_controller.dart';

class MachineTrackingView extends BaseView<MachineTrackingController> {
  const MachineTrackingView({super.key});

  void _showOptionPicker(
    BuildContext context, {
    required String filterKey,
    required String title,
    required IconData icon,
  }) {
    final options =
        controller.allocationController.filterOptions[filterKey] ?? [];
    if (options.isEmpty) {
      AppSnackbar.info('No options available for $title.');
      return;
    }

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => FilterOptionBottomSheet(
        title: title,
        icon: icon,
        options: options,
        selectedId: controller.selectedIdForKey(filterKey) ?? 0,
        onSelected: (option) =>
            controller.setSelectedIdForKey(filterKey, option.id),
        onClear: () => controller.setSelectedIdForKey(filterKey, null),
      ),
    );
  }

  @override
  Widget buildView(BuildContext context) {
    final allocationController = controller.allocationController;

    return Stack(
      children: [
        SafeArea(
          child: Column(
            children: [
              Expanded(
                child: ListView(
                  padding: EdgeInsets.fromLTRB(16.w, 16.h, 16.w, 16.h),
                  physics: const BouncingScrollPhysics(),
                  children: [
                    Obx(
                      () => allocationController.filterOptions.isEmpty
                          ? Padding(
                              padding: EdgeInsets.only(bottom: 12.h),
                              child: Text(
                                'Loading filter options…',
                                style: AppTextStyles.medium.copyWith(
                                  color: context.textSecondaryColor,
                                  fontSize: 13.sp,
                                ),
                              ),
                            )
                          : const SizedBox.shrink(),
                    ),
                    _buildFilterFormCard(context),
                  ],
                ),
              ),
              Padding(
                padding: EdgeInsets.fromLTRB(16.w, 8.h, 16.w, 16.h),
                child: SizedBox(
                  width: double.infinity,
                  height: 50.h,
                  child: Obx(
                    () => ElevatedButton.icon(
                      onPressed: controller.isSearching.value
                          ? null
                          : controller.search,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        foregroundColor: Colors.white,
                        disabledBackgroundColor:
                            AppColors.primary.withValues(alpha: 0.5),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12.r),
                        ),
                        elevation: 0,
                      ),
                      icon: Icon(Icons.search_rounded, size: 22.sp),
                      label: Text(
                        'Search Machines',
                        style: AppTextStyles.bold.copyWith(fontSize: 16.sp),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        Obx(
          () => controller.isSearching.value
              ? Positioned.fill(
                  child: Container(
                    color: Colors.black.withValues(alpha: 0.35),
                    child: Center(
                      child: LoadingAnimationWidget.staggeredDotsWave(
                        color: AppColors.primary,
                        size: 48.sp,
                      ),
                    ),
                  ),
                )
              : const SizedBox.shrink(),
        ),
      ],
    );
  }

  Widget _buildFilterFormCard(BuildContext context) {
    final allocationController = controller.allocationController;

    return Container(
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: context.surfaceColor,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: context.borderColor.withValues(alpha: 0.4)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(
              alpha: context.isDark ? 0.2 : 0.04,
            ),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Search Criteria',
            style: AppTextStyles.bold.copyWith(
              color: context.textColor,
              fontSize: 16.sp,
            ),
          ),
          SizedBox(height: 4.h),
          Text(
            'Filter machines to check location history.',
            style: AppTextStyles.medium.copyWith(
              color: context.textSecondaryColor,
              fontSize: 13.sp,
            ),
          ),
          SizedBox(height: 16.h),
          _buildDropdownsList(context, allocationController),
          SizedBox(height: 12.h),
          FilterSerialField(
            label: 'Machine Serial No',
            controller: controller.serialController,
            hint: 'Enter serial number',
          ),
        ],
      ),
    );
  }

  Widget _buildDropdownsList(
    BuildContext context,
    dynamic allocationController,
  ) {
    const dropdownFields = <({String key, String label, IconData icon})>[
      (key: 'CompanyMasterID', label: 'Company', icon: Icons.business_rounded),
      (
        key: 'MachineTypeID',
        label: 'Machine Type',
        icon: Icons.precision_manufacturing_rounded,
      ),
      (
        key: 'MachineCategoryID',
        label: 'Machine Category',
        icon: Icons.category_rounded,
      ),
      (
        key: 'MachineSubCategoryID',
        label: 'Machine Sub Category',
        icon: Icons.subdirectory_arrow_right_rounded,
      ),
      (
        key: 'MachineStatusID',
        label: 'Machine Status',
        icon: Icons.info_outline_rounded,
      ),
      (key: 'LocationID', label: 'Location', icon: Icons.location_on_rounded),
    ];

    return Column(
      children: dropdownFields.map((field) {
        return Padding(
          padding: EdgeInsets.only(bottom: 12.h),
          child: Obx(() {
            final displayName = controller.displayNameForKey(field.key);
            return FilterDropdownField(
              label: field.label,
              value: displayName,
              hint: 'Select ${field.label}',
              onTap: allocationController.filterOptions.isEmpty
                  ? null
                  : () => _showOptionPicker(
                        context,
                        filterKey: field.key,
                        title: field.label,
                        icon: field.icon,
                      ),
              onClear: displayName != null
                  ? () => controller.setSelectedIdForKey(field.key, null)
                  : null,
            );
          }),
        );
      }).toList(),
    );
  }
}
