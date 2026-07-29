import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../domain/entities/scanned_machine_allocation.dart';
import '../../../../routes/app_routes.dart';
import '../../../../shared/theme/app_colors.dart';
import '../../../../shared/theme/app_text_styles.dart';
import '../../../../shared/theme/app_theme.dart';
import '../../../../shared/widgets/app_loader.dart';
import '../../controllers/machine_tracking_controller.dart';
import 'tracking_history_dialog.dart';

/// Card for a single machine in the tracking results list.
class TrackingMachineCard extends StatelessWidget {
  const TrackingMachineCard({
    super.key,
    required this.machine,
    required this.controller,
  });

  final ScannedMachineAllocation machine;
  final MachineTrackingController controller;

  Color _statusColor(String statusText) {
    final lower = statusText.toLowerCase();
    if (lower == 'active' ||
        lower == 'available' ||
        lower == 'assigned' ||
        lower == 'allocated') {
      return AppColors.success;
    } else if (lower == 'revoke' || lower == 'inactive') {
      return AppColors.error;
    }
    return AppColors.info;
  }

  @override
  Widget build(BuildContext context) {
    final statusText = machine.status;
    final color = _statusColor(statusText);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        _StatusPill(statusText: statusText, color: color),
        _CardBody(
          machine: machine,
          color: color,
          onTap: () => Get.toNamed(
            AppRoutes.machineDetail,
            arguments: machine.toMachineEntity(),
          ),
          onViewHistory: () => _viewHistory(context),
        ),
      ],
    );
  }

  Future<void> _viewHistory(BuildContext context) async {
    Get.dialog(
      const Center(child: AppLoader()),
      barrierDismissible: false,
    );

    final history =
        await controller.fetchTrackingHistory(machine.machineId);

    Get.back();
    if (!context.mounted) return;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => TrackingHistoryDialog(
        machineCode: machine.machineCode,
        machineName: machine.machineName,
        historyList: history,
      ),
    );
  }
}

// ── Status pill above the card ─────────────────────────────────────
class _StatusPill extends StatelessWidget {
  const _StatusPill({required this.statusText, required this.color});

  final String statusText;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(8.r),
          topRight: Radius.circular(8.r),
        ),
        boxShadow: [
          BoxShadow(
            color: color.withValues(alpha: 0.3),
            blurRadius: 4,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: Text(
        statusText.trim().isNotEmpty ? statusText : 'No Status',
        style: AppTextStyles.semiBold.copyWith(
          color: Colors.white,
          fontSize: 10.sp,
        ),
      ),
    );
  }
}

// ── Card body ──────────────────────────────────────────────────────
class _CardBody extends StatelessWidget {
  const _CardBody({
    required this.machine,
    required this.color,
    required this.onTap,
    required this.onViewHistory,
  });

  final ScannedMachineAllocation machine;
  final Color color;
  final VoidCallback onTap;
  final VoidCallback onViewHistory;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: context.surfaceColor,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(16.r),
          bottomLeft: Radius.circular(16.r),
          bottomRight: Radius.circular(16.r),
        ),
        border: Border.all(
          color: context.borderColor.withValues(alpha: 0.35),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(
              alpha: context.isDark ? 0.22 : 0.04,
            ),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16.r),
        child: InkWell(
          borderRadius: BorderRadius.circular(16.r),
          onTap: onTap,
          child: Padding(
            padding: EdgeInsets.fromLTRB(16.w, 14.h, 16.w, 14.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _headerRow(context),
                SizedBox(height: 10.h),
                _infoRow(
                  context,
                  Icons.qr_code_rounded,
                  machine.machineSerialId,
                ),
                SizedBox(height: 6.h),
                _infoRow(
                  context,
                  Icons.location_on_rounded,
                  machine.originalLocationName.isNotEmpty
                      ? machine.originalLocationName
                      : 'Not allocated',
                ),
                if (machine.allocatedBy.isNotEmpty) ...[
                  SizedBox(height: 6.h),
                  _infoRow(
                    context,
                    Icons.person_outline_rounded,
                    machine.allocatedBy,
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _headerRow(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                machine.machineCode,
                style: AppTextStyles.bold.copyWith(
                  color: context.textColor,
                  fontSize: 15.sp,
                ),
              ),
              SizedBox(height: 2.h),
              Text(
                machine.machineName,
                style: AppTextStyles.medium.copyWith(
                  color: context.textSecondaryColor,
                  fontSize: 12.sp,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
        SizedBox(width: 8.w),
        GestureDetector(
          onTap: onViewHistory,
          child: Container(
            padding: EdgeInsets.all(7.r),
            decoration: BoxDecoration(
              color: AppColors.primary.withValues(alpha: 0.08),
              shape: BoxShape.circle,
              border: Border.all(
                color: AppColors.primary.withValues(alpha: 0.25),
              ),
            ),
            child: Icon(
              Icons.visibility_rounded,
              size: 16.sp,
              color: AppColors.primary,
            ),
          ),
        ),
      ],
    );
  }

  Widget _infoRow(BuildContext context, IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, size: 13.sp, color: context.textTertiaryColor),
        SizedBox(width: 4.w),
        Expanded(
          child: Text(
            text,
            style: AppTextStyles.regular.copyWith(
              color: context.textTertiaryColor,
              fontSize: 12.sp,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}
