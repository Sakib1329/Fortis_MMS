import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:google_nav_bar/google_nav_bar.dart';

import '../../../../shared/theme/app_colors.dart';
import '../../../../shared/theme/app_theme.dart';
import '../../../machine_allocation/controllers/machine_allocation_controller.dart';
import '../../../machine_allocation/views/widgets/allocation_speed_dial.dart';
import '../../controllers/main_controller.dart';

/// Bottom navigation bar for the main view.
class MainBottomNavBar extends StatelessWidget {
  const MainBottomNavBar({
    super.key,
    required this.controller,
    required this.allocationController,
  });

  final MainController controller;
  final MachineAllocationController allocationController;

  bool get _shouldDimFab =>
      controller.selectedIndex == 2 &&
      allocationController.isFabOpen.value;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          decoration: BoxDecoration(
            color: context.surfaceColor,
            boxShadow: [
              BoxShadow(
                blurRadius: 16,
                color: Colors.black.withValues(
                  alpha: context.isDark ? 0.3 : 0.06,
                ),
                offset: const Offset(0, -4),
              ),
            ],
            borderRadius:
                BorderRadius.vertical(top: Radius.circular(20.r)),
          ),
          child: SafeArea(
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: 10.w,
                vertical: 8.h,
              ),
              child: Obx(
                () => GNav(
                  rippleColor:
                      AppColors.primary.withValues(alpha: 0.1),
                  hoverColor:
                      AppColors.primary.withValues(alpha: 0.1),
                  gap: 8,
                  activeColor: AppColors.primary,
                  iconSize: 22.sp,
                  padding: EdgeInsets.symmetric(
                    horizontal: 14.w,
                    vertical: 12.h,
                  ),
                  duration: const Duration(milliseconds: 300),
                  tabBackgroundColor:
                      AppColors.primary.withValues(alpha: 0.08),
                  color: context.textSecondaryColor,
                  selectedIndex: controller.selectedIndex,
                  onTabChange: controller.changeIndex,
                  tabs: _buildTabs(controller.selectedIndex),
                ),
              ),
            ),
          ),
        ),
        Obx(
          () => Positioned.fill(
            child: AllocationFabDimLayer(visible: _shouldDimFab),
          ),
        ),
      ],
    );
  }

  List<GButton> _buildTabs(int selectedIndex) {
    return [
      GButton(
        icon: selectedIndex == 0
            ? Icons.home_rounded
            : Icons.home_outlined,
        text: 'Home',
      ),
      GButton(
        icon: selectedIndex == 1
            ? Icons.query_stats_rounded
            : Icons.query_stats_outlined,
        text: 'Tracking',
      ),
      GButton(
        icon: selectedIndex == 2
            ? Icons.qr_code_scanner_rounded
            : Icons.qr_code_scanner,
        text: 'Allocation',
      ),
      GButton(
        icon: selectedIndex == 3
            ? Icons.precision_manufacturing_rounded
            : Icons.precision_manufacturing_outlined,
        text: 'Machines',
      ),
      GButton(
        icon: selectedIndex == 4
            ? Icons.settings_rounded
            : Icons.settings_outlined,
        text: 'Settings',
      ),
    ];
  }
}
