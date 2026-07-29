import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../shared/theme/app_colors.dart';
import '../../../../shared/theme/app_text_styles.dart';
import '../../../../shared/theme/app_theme.dart';
import '../../controllers/machine_allocation_controller.dart';

class BulkAllocationEmptyState extends StatelessWidget {
  const BulkAllocationEmptyState({super.key, required this.controller});

  final MachineAllocationController controller;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: EdgeInsets.all(24.r),
            decoration: BoxDecoration(
              color: AppColors.primary.withValues(alpha: 0.08),
              shape: BoxShape.circle,
            ),
            child: Image.asset(
              'assets/images/scan.png',
              height: 80.h,
              width: 80.w,
              fit: BoxFit.contain,
            ),
          ),
          SizedBox(height: 28.h),
          GestureDetector(
            onTap: () {
              if (!controller.isFabOpen.value) {
                controller.toggleFab();
              }
            },
            child: RichText(
              textAlign: TextAlign.center,
              text: TextSpan(
                children: [
                  TextSpan(
                    text: 'Tap to ',
                    style: AppTextStyles.medium.copyWith(
                      color: context.textSecondaryColor,
                      fontSize: 15.sp,
                    ),
                  ),
                  TextSpan(
                    text: 'scan machine barcode',
                    style: AppTextStyles.bold.copyWith(
                      color: AppColors.primary,
                      fontSize: 15.sp,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
