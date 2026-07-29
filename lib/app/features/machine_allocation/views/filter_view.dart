import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';

import '../../../core/base/base_view.dart';
import '../../../shared/theme/app_colors.dart';
import '../../../shared/theme/app_text_styles.dart';
import '../../../shared/theme/app_theme.dart';
import '../../../shared/widgets/app_snackbar.dart';
import '../controllers/filter_allocation_controller.dart';
import 'widgets/filter_form_card.dart';
import 'widgets/filter_option_bottom_sheet.dart';

class FilterView extends BaseView<FilterAllocationController> {
  const FilterView({super.key});

  @override
  bool get wrapWithScaffold => true;

  @override
  PreferredSizeWidget? buildAppBar(BuildContext context) {
    return AppBar(
      title: Text(
        'Search Filters',
        style: AppTextStyles.bold.copyWith(
          color: context.textColor,
          fontSize: 18.sp,
        ),
      ),
      backgroundColor: context.scaffoldColor,
      elevation: 0,
      iconTheme: IconThemeData(color: context.textColor),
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
              onPressed:
                  controller.isSearching.value ? null : controller.search,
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
                'Search',
                style: AppTextStyles.bold.copyWith(fontSize: 16.sp),
              ),
            ),
          ),
        ),
      ),
    );
  }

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
        ListView(
          padding: EdgeInsets.fromLTRB(16.w, 16.h, 16.w, 100.h),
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
            FilterFormCard(
              filterController: controller,
              allocationController: allocationController,
              onPickOption: _showOptionPicker,
            ),
          ],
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
}
