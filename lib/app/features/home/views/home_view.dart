import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../core/base/base_view.dart';
import '../../../shared/theme/app_colors.dart';
import '../../../shared/theme/app_text_styles.dart';
import '../../../shared/theme/app_theme.dart';
import '../../main/controllers/main_controller.dart';
import '../controllers/home_controller.dart';

class HomeView extends BaseView<HomeController> {
  const HomeView({super.key});

  @override
  Widget buildView(BuildContext context) {
    return RefreshIndicator(
      onRefresh: controller.fetchDashboardStats,
      color: AppColors.primary,
      child: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 20.h,),
            Divider(height: 10.h,),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 12.h),
              child: Text(
                'Machine Overview',
                style: AppTextStyles.bold.copyWith(
                  color: context.textColor,
                  fontSize: 16.sp,
                ),
              ),
            ),

            // Dashboard Stats Grid
            Obx(() {
              if (controller.isLoadingStats.value &&
                  controller.totalMachines.value == 0) {
                return Padding(
                  padding: EdgeInsets.symmetric(vertical: 40.h),
                  child: const Center(
                    child: CircularProgressIndicator(
                      color: AppColors.primary,
                    ),
                  ),
                );
              }
              return const SizedBox.shrink();
            }),

            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: GridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: 2,
                crossAxisSpacing: 12.w,
                mainAxisSpacing: 12.h,
                childAspectRatio: 1.12,
                children: [
                  Obx(() => _buildStatCard(
                        context: context,
                        title: 'Total Machine',
                        value: '${controller.totalMachines.value}',
                        icon: Icons.precision_manufacturing_rounded,
                        color: AppColors.primary,
                        onTap: () =>
                            Get.find<MainController>().changeIndex(3),
                      )),
                  Obx(() => _buildStatCard(
                        context: context,
                        title: 'Active Machine',
                        value: '${controller.activeMachines.value}',
                        icon: Icons.check_circle_rounded,
                        color: AppColors.success,
                        onTap: null,
                      )),
                  Obx(() => _buildStatCard(
                        context: context,
                        title: 'Upcoming Servicing',
                        value: '${controller.upcomingServicing.value}',
                        icon: Icons.build_circle_rounded,
                        color: AppColors.warning,
                        onTap: null,
                      )),
                  Obx(() => _buildStatCard(
                        context: context,
                        title: 'Upcoming Lubricant',
                        value: '${controller.upcomingLubricant.value}',
                        icon: Icons.opacity_rounded,
                        color: AppColors.info,
                        onTap: null,
                      )),
                ],
              ),
            ),

            SizedBox(height: 24.h),
          ],
        ),
      ),
    );
  }

  Widget _buildStatCard({
    required BuildContext context,
    required String title,
    required String value,
    required IconData icon,
    required Color color,
    required VoidCallback? onTap,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(
          color: color.withValues(alpha: 0.2),
          width: 1.5,
        ),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20.r),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: onTap,
            borderRadius: BorderRadius.circular(20.r),
            child: Stack(
              children: [
                // Watermark Icon in bottom-right corner
                Positioned(
                  bottom: -12.h,
                  right: -12.w,
                  child: Icon(
                    icon,
                    size: 100.sp,
                    color: color.withValues(alpha: 0.12),
                  ),
                ),
                // Foreground content
                Padding(
                  padding: EdgeInsets.all(16.r),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Container(
                            padding: EdgeInsets.all(8.r),
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha: context.isDark ? 0.08 : 0.4),
                              shape: BoxShape.circle,
                            ),
                            child: Icon(icon, color: color, size: 22.sp),
                          ),
                          if (onTap != null)
                            Icon(
                              Icons.arrow_forward_ios_rounded,
                              color: color,
                              size: 14.sp,
                            ),
                        ],
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            value,
                            style: AppTextStyles.bold.copyWith(
                              color: color,
                              fontSize: 26.sp,
                            ),
                          ),
                          SizedBox(height: 4.h),
                          Text(
                            title,
                            style: AppTextStyles.bold.copyWith(
                              color: color.withValues(alpha: 0.8),
                              fontSize: 12.sp,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

}
