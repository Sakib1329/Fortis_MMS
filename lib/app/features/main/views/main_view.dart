import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/base/base_view.dart';
import '../../../core/services/auth_service.dart';
import '../../../routes/app_routes.dart';
import '../../../shared/theme/app_colors.dart';
import '../../../shared/theme/app_text_styles.dart';
import '../../../shared/theme/app_theme.dart';
import '../../../shared/widgets/app_dialog.dart';
import '../../home/controllers/home_controller.dart';
import '../../home/views/home_view.dart';
import '../../machine_allocation/controllers/machine_allocation_controller.dart';
import '../../machine_allocation/views/allocation_hub_view.dart';
import '../../machine_allocation/views/widgets/allocation_speed_dial.dart';
import '../../machine_info/views/machine_info_view.dart';
import '../../machine_tracking/views/machine_tracking_view.dart';
import '../../settings/views/settings_view.dart';
import '../controllers/main_controller.dart';
import 'widgets/main_nav_widgets.dart';

class MainView extends BaseView<MainController> {
  const MainView({super.key});

  @override
  bool get wrapWithScaffold => true;

  MachineAllocationController get _allocationCtrl =>
      Get.find<MachineAllocationController>();

  @override
  PreferredSizeWidget buildAppBar(BuildContext context) {
    return PreferredSize(
      preferredSize: const Size.fromHeight(kToolbarHeight),
      child: Stack(
        fit: StackFit.passthrough,
        children: [
          Obx(() => controller.selectedIndex == 0
              ? _homeAppBar(context)
              : _defaultAppBar(context)),
          Obx(() => Positioned.fill(
                child: AllocationFabDimLayer(
                  visible: controller.selectedIndex == 2 &&
                      _allocationCtrl.isFabOpen.value,
                ),
              )),
        ],
      ),
    );
  }

  AppBar _homeAppBar(BuildContext context) {
    final user = AuthService.to.currentUser;
    return AppBar(
      centerTitle: false,
      title: Padding(
        padding: EdgeInsets.symmetric(horizontal: 10.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Welcome,',
                style: AppTextStyles.regular.copyWith(
                    color: context.textSecondaryColor, fontSize: 12.sp)),
            Text(user?.fullName ?? 'User',
                style: AppTextStyles.bold.copyWith(
                    color: context.textColor, fontSize: 18.sp)),
          ],
        ),
      ),
      actions: [
        IconButton(
          icon: Icon(Icons.logout_rounded,
              color: AppColors.error, size: 24.sp),
          tooltip: 'Sign Out',
          onPressed: () => _confirmLogout(context),
        ),
        SizedBox(width: 8.w),
      ],
    );
  }

  AppBar _defaultAppBar(BuildContext context) {
    final idx = controller.selectedIndex;
    const titles = ['', 'Machine Tracking', 'Allocate Machines',
        'Machine Info', 'Settings'];
    return AppBar(
      title: Text(titles[idx]),
      actions: idx == 2
          ? [
              IconButton(
                icon: Icon(Icons.history_rounded, size: 24.sp),
                tooltip: 'Allocation History',
                onPressed: () => Get.toNamed(AppRoutes.allocationHistory),
              ),
              SizedBox(width: 8.w),
            ]
          : null,
    );
  }

  @override
  Widget? buildFloatingActionButton(BuildContext context) {
    return Obx(() {
      if (controller.selectedIndex != 2) return const SizedBox.shrink();
      return AllocationSpeedDialFab(
        controller: _allocationCtrl,
        heroTagPrefix: 'main_hub',
      );
    });
  }

  @override
  Widget buildView(BuildContext context) {
    return Obx(
      () => IndexedStack(
        index: controller.selectedIndex,
        children: [
          const HomeView(),
          const MachineTrackingView(),
          Stack(
            fit: StackFit.expand,
            children: [
              const AllocationHubView(),
              AllocationFabDimOverlay(
                controller: _allocationCtrl,
                active: controller.selectedIndex == 2,
              ),
            ],
          ),
          const MachineInfoView(),
          const SettingsView(),
        ],
      ),
    );
  }

  @override
  Widget? buildBottomNavigationBar(BuildContext context) {
    return MainBottomNavBar(
      controller: controller,
      allocationController: _allocationCtrl,
    );
  }

  Future<void> _confirmLogout(BuildContext context) async {
    final confirmed = await AppDialog.confirm(
      title: 'Logout',
      message: 'Are you sure you want to log out?',
      confirmLabel: 'Logout',
      cancelLabel: 'Cancel',
      isDanger: true,
    );
    if (confirmed) {
      Get.find<HomeController>().logout();
    }
  }
}
