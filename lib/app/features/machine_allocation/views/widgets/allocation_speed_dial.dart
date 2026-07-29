import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../../routes/app_routes.dart';
import '../../controllers/machine_allocation_controller.dart';
import '../../../../shared/theme/app_colors.dart';
import '../../../../shared/theme/app_text_styles.dart';

/// Material FAB size — stable across devices.
const double kAllocationMainFabSize = 70;
const double kAllocationMiniFabSize = 70;

/// Speed-dial FAB for [Scaffold.floatingActionButton].
class AllocationSpeedDialFab extends StatelessWidget {
  final MachineAllocationController controller;
  final bool showBulkRouteOnSuccess;
  final String heroTagPrefix;

  const AllocationSpeedDialFab({
    super.key,
    required this.controller,
    this.showBulkRouteOnSuccess = true,
    this.heroTagPrefix = 'allocation',
  });

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final isOpen = controller.isFabOpen.value;

      return Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          _AnimatedDialOption(
            visible: isOpen,
            index: 0,
            child: _DialOption(
              label: 'Filter',
              icon: Icons.filter_list_rounded,
              heroTag: '${heroTagPrefix}_filter',
              onTap: () {
                controller.toggleFab();
                Get.toNamed(AppRoutes.filterAllocation);
              },
            ),
          ),
          SizedBox(height: 20.h),
          _AnimatedDialOption(
            visible: isOpen,
            index: 1,
            child: _DialOption(
              label: 'Scanner',
              icon: Icons.qr_code_scanner_rounded,
              heroTag: '${heroTagPrefix}_scanner',
              onTap: () {
                controller.toggleFab();
                Get.toNamed(
                  AppRoutes.scannerAllocation,
                  arguments: {'showBulkRouteOnSuccess': showBulkRouteOnSuccess},
                );
              },
            ),
          ),
          SizedBox(height: 20.h),
          _MainFabButton(isOpen: isOpen, onTap: controller.toggleFab),
        ],
      );
    });
  }
}

/// Animated black veil — use on app bar, nav bar, or [Scaffold.body].
class AllocationFabDimLayer extends StatelessWidget {
  final bool visible;

  const AllocationFabDimLayer({super.key, required this.visible});

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: AnimatedOpacity(
        opacity: visible ? 1 : 0,
        duration: const Duration(milliseconds: 280),
        curve: Curves.easeInOut,
        child: ColoredBox(color: Colors.black.withValues(alpha: 0.72)),
      ),
    );
  }
}

/// Tappable dim barrier for [Scaffold.body] (tap closes FAB).
class AllocationFabDimOverlay extends StatelessWidget {
  final MachineAllocationController controller;
  final bool active;

  const AllocationFabDimOverlay({
    super.key,
    required this.controller,
    required this.active,
  });

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final isFabOpen = controller.isFabOpen.value;
      final visible = active && isFabOpen;

      return IgnorePointer(
        ignoring: !visible,
        child: GestureDetector(
          onTap: controller.toggleFab,
          behavior: HitTestBehavior.opaque,
          child: AllocationFabDimLayer(visible: visible),
        ),
      );
    });
  }
}

class _MainFabButton extends StatelessWidget {
  final bool isOpen;
  final VoidCallback onTap;

  const _MainFabButton({required this.isOpen, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.primary,
      elevation: 6,
      shadowColor: AppColors.primary.withValues(alpha: 0.45),
      shape: const CircleBorder(),
      child: InkWell(
        onTap: onTap,
        customBorder: const CircleBorder(),
        child: SizedBox(
          width: kAllocationMainFabSize,
          height: kAllocationMainFabSize,
          child: AnimatedRotation(
            turns: isOpen ? -0.125 : 0,
            duration: const Duration(milliseconds: 280),
            curve: Curves.easeOutCubic,
            child: Center(
              child: Icon(Icons.add,size: 45.sp,color: Colors.white,)
            ),
          ),
        ),
      ),
    );
  }
}

class _AnimatedDialOption extends StatelessWidget {
  final bool visible;
  final int index;
  final Widget child;

  const _AnimatedDialOption({
    required this.visible,
    required this.index,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedSlide(
      offset: visible ? Offset.zero : const Offset(0, 0.35),
      duration: const Duration(milliseconds: 280),
      curve: Curves.easeOutCubic,
      child: AnimatedOpacity(
        opacity: visible ? 1 : 0,
        duration: const Duration(milliseconds: 220),
        curve: Curves.easeOut,
        child: IgnorePointer(
          ignoring: !visible,
          child: TweenAnimationBuilder<double>(
            tween: Tween(begin: 0.85, end: visible ? 1.0 : 0.85),
            duration: const Duration(milliseconds: 280),
            curve: Curves.easeOutBack,
            builder: (context, scale, child) => Transform.scale(
              scale: scale,
              alignment: Alignment.centerRight,
              child: child,
            ),
            child: child,
          ),
        ),
      ),
    );
  }
}

class _DialOption extends StatelessWidget {
  final String label;
  final IconData icon;
  final String heroTag;
  final VoidCallback onTap;

  const _DialOption({
    required this.label,
    required this.icon,
    required this.heroTag,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return DefaultTextStyle(
      style: const TextStyle(decoration: TextDecoration.none),
      child: Padding(
        padding:  EdgeInsets.only(right:30.w),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Material(
              color: Colors.white,
              elevation: 4,
              shadowColor: Colors.black.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(10),
              child: InkWell(
                onTap: onTap,
                borderRadius: BorderRadius.circular(10),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                  child: Text(
                    label,
                    style: AppTextStyles.bold.copyWith(
                      color: Colors.black,
                      fontSize: 16.sp,
                      letterSpacing: 2,
                      decoration: TextDecoration.none,
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 12),
            SizedBox(
              width: 40,
              height: 40,
              child: FloatingActionButton(
                heroTag: heroTag,
                elevation: 4,
                backgroundColor: Colors.white,
                onPressed: onTap,
                child: Icon(icon, color: Colors.black, size: 22),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
