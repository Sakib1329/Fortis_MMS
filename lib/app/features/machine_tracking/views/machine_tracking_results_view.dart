import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../core/base/base_view.dart';
import '../../../shared/theme/app_colors.dart';
import '../../../shared/theme/app_text_styles.dart';
import '../../../shared/theme/app_theme.dart';
import '../controllers/machine_tracking_controller.dart';
import 'widgets/tracking_machine_card.dart';

class MachineTrackingResultsView
    extends BaseView<MachineTrackingController> {
  const MachineTrackingResultsView({super.key});

  @override
  bool get wrapWithScaffold => true;

  @override
  PreferredSizeWidget? buildAppBar(BuildContext context) {
    return AppBar(
      title: Text(
        'Tracking Results',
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
  Widget buildView(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSearchBar(context),
        _buildCountRow(context),
        SizedBox(height: 8.h),
        _buildList(context),
      ],
    );
  }

  Widget _buildSearchBar(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(16.w, 12.h, 16.w, 0),
      child: TextField(
        controller: controller.resultSearchController,
        onChanged: controller.onResultSearchChanged,
        style: AppTextStyles.regular.copyWith(
          color: context.textColor,
          fontSize: 14.sp,
        ),
        decoration: InputDecoration(
          hintText: 'Search by code, serial, name…',
          hintStyle: AppTextStyles.regular.copyWith(
            color: context.textTertiaryColor,
            fontSize: 13.sp,
          ),
          prefixIcon: Obx(
            () => controller.isLiveSearching.value
                ? Padding(
                    padding: EdgeInsets.all(12.r),
                    child: SizedBox(
                      width: 18.sp,
                      height: 18.sp,
                      child: const CircularProgressIndicator(
                        strokeWidth: 2,
                        color: AppColors.primary,
                      ),
                    ),
                  )
                : Icon(
                    Icons.search_rounded,
                    color: context.textTertiaryColor,
                    size: 20.sp,
                  ),
          ),
          filled: true,
          fillColor: context.surfaceColor,
          contentPadding: EdgeInsets.symmetric(
            horizontal: 16.w,
            vertical: 12.h,
          ),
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
    );
  }

  Widget _buildCountRow(BuildContext context) {
    return Obx(() {
      final count = controller.searchResults.length;
      return Padding(
        padding: EdgeInsets.fromLTRB(16.w, 10.h, 16.w, 0),
        child: Text(
          '$count machine(s) found',
          style: AppTextStyles.medium.copyWith(
            color: context.textSecondaryColor,
            fontSize: 12.sp,
          ),
        ),
      );
    });
  }

  Widget _buildList(BuildContext context) {
    return Expanded(
      child: Obx(() {
        final machines = controller.searchResults;
        if (machines.isEmpty) {
          return Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.search_off_rounded,
                  size: 48.sp,
                  color: context.textTertiaryColor,
                ),
                SizedBox(height: 12.h),
                Text(
                  'No machines found',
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
          padding: EdgeInsets.fromLTRB(16.w, 8.h, 16.w, 40.h),
          physics: const BouncingScrollPhysics(),
          itemCount: machines.length,
          separatorBuilder: (context, index) => SizedBox(height: 20.h),
          itemBuilder: (context, index) {
            return TrackingMachineCard(
              machine: machines[index],
              controller: controller,
            );
          },
        );
      }),
    );
  }
}
