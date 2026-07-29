import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../core/base/base_view.dart';
import '../../../shared/theme/app_colors.dart';
import '../../../shared/theme/app_text_styles.dart';
import '../../../shared/theme/app_theme.dart';
import '../../../shared/widgets/allocation_queue_card.dart';
import '../controllers/machine_allocation_controller.dart';

class AllocationHubView extends BaseView<MachineAllocationController> {
  const AllocationHubView({super.key});

  @override
  Widget buildView(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: EdgeInsets.fromLTRB(20.w, 16.h, 20.w, 24.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(height: 16.h),
            _HeroSection(),
            SizedBox(height: 28.h),
            Obx(() {
              final count = controller.scannedAllocations.length;
              if (count == 0) {
                return _EmptyHint(context);
              }
              return AllocationQueueCard(count: count);
            }),
          ],
        ),
      ),
    );
  }
}

class _HeroSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          padding: EdgeInsets.all(28.r),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                AppColors.primary.withValues(alpha: 0.1),
                AppColors.primary.withValues(alpha: 0.02),
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            shape: BoxShape.circle,
          ),
          child: Container(
            padding: EdgeInsets.all(22.r),
            decoration: BoxDecoration(
              color: AppColors.primary.withValues(alpha: 0.1),
              shape: BoxShape.circle,
            ),
            child: Image.asset(
              'assets/images/scan.png',
              width: 56,
              height: 56,
              color: AppColors.primary,
            ),
          ),
        ),
        SizedBox(height: 24.h),
        Text(
          'Machine Allocation',
          style: AppTextStyles.bold.copyWith(
            color: context.textColor,
            fontSize: 22.sp,
            decoration: TextDecoration.none,
          ),
        ),
        SizedBox(height: 8.h),
        Text(
          'Tap + to filter or scan machines,\nthen assign locations in the queue',
          textAlign: TextAlign.center,
          style: AppTextStyles.medium.copyWith(
            color: context.textSecondaryColor,
            fontSize: 14.sp,
            decoration: TextDecoration.none,
            height: 1.4,
          ),
        ),
      ],
    );
  }
}

class _EmptyHint extends StatelessWidget {
  final BuildContext context;

  const _EmptyHint(this.context);

  @override
  Widget build(BuildContext _) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(20.r),
      decoration: BoxDecoration(
        color: context.surfaceColor,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(
          color: context.borderColor.withValues(alpha: 0.35),
        ),
      ),
      child: Row(
        children: [
          Icon(
            Icons.touch_app_rounded,
            color: context.textTertiaryColor,
            size: 28.sp,
          ),
          SizedBox(width: 14.w),
          Expanded(
            child: Text(
              'Use the button below to filter or scan machines',
              style: AppTextStyles.medium.copyWith(
                color: context.textSecondaryColor,
                fontSize: 13.sp,
                decoration: TextDecoration.none,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
