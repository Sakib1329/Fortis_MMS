import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../../../../domain/entities/machine_tracking_history.dart';
import '../../../../shared/theme/app_colors.dart';
import '../../../../shared/theme/app_text_styles.dart';
import '../../../../shared/theme/app_theme.dart';

class TrackingHistoryDialog extends StatelessWidget {
  final String machineCode;
  final String machineName;
  final List<MachineTrackingHistory> historyList;

  const TrackingHistoryDialog({
    super.key,
    required this.machineCode,
    required this.machineName,
    required this.historyList,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 0.8.sh,
      decoration: BoxDecoration(
        color: context.scaffoldColor,
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(24.r),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Drag handle
          Center(
            child: Container(
              margin: EdgeInsets.only(top: 12.h, bottom: 8.h),
              width: 40.w,
              height: 4.h,
              decoration: BoxDecoration(
                color: context.borderColor.withValues(alpha: 0.6),
                borderRadius: BorderRadius.circular(2.r),
              ),
            ),
          ),
          
          // Header info
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 8.h),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        machineCode,
                        style: AppTextStyles.bold.copyWith(
                          color: context.textColor,
                          fontSize: 18.sp,
                        ),
                      ),
                      SizedBox(height: 2.h),
                      Text(
                        machineName,
                        style: AppTextStyles.medium.copyWith(
                          color: context.textSecondaryColor,
                          fontSize: 13.sp,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.close_rounded),
                  onPressed: () => Get.back(),
                ),
              ],
            ),
          ),
          const Divider(),

          // History content
          Flexible(
            child: historyList.isEmpty
                ? _buildEmptyState(context)
                : ListView.builder(
                    padding: EdgeInsets.fromLTRB(20.w, 12.h, 20.w, 32.h),
                    physics: const BouncingScrollPhysics(),
                    shrinkWrap: true,
                    itemCount: historyList.length,
                    itemBuilder: (context, index) {
                      final item = historyList[index];
                      final isLast = index == historyList.length - 1;
                      return _buildTimelineItem(context, item, isLast);
                    },
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 48.h, horizontal: 24.w),
      alignment: Alignment.center,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.history_toggle_off_rounded,
            size: 48.sp,
            color: context.textTertiaryColor,
          ),
          SizedBox(height: 12.h),
          Text(
            'No History Found',
            style: AppTextStyles.bold.copyWith(
              color: context.textColor,
              fontSize: 15.sp,
            ),
          ),
          SizedBox(height: 4.h),
          Text(
            'This machine has no tracked allocation history.',
            style: AppTextStyles.regular.copyWith(
              color: context.textSecondaryColor,
              fontSize: 13.sp,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildTimelineItem(
    BuildContext context,
    MachineTrackingHistory item,
    bool isLast,
  ) {
    final bool isAssigned = item.status.toLowerCase() == 'assigned';
    final Color badgeColor = isAssigned ? AppColors.success : AppColors.error;
    final IconData icon = isAssigned ? Icons.check_circle_rounded : Icons.cancel_rounded;

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Timeline graphics (vertical line and dot)
          Column(
            children: [
              Container(
                margin: EdgeInsets.symmetric(vertical: 2.h),
                child: Icon(
                  icon,
                  size: 20.sp,
                  color: badgeColor,
                ),
              ),
              Expanded(
                child: isLast
                    ? const SizedBox.shrink()
                    : VerticalDivider(
                        color: context.borderColor.withValues(alpha: 0.6),
                        thickness: 1.5,
                        width: 20.w,
                      ),
              ),
            ],
          ),
          SizedBox(width: 14.w),
          
          // History Card Content
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(bottom: 24.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        DateFormat('dd MMM, yyyy').format(item.allocationDate),
                        style: AppTextStyles.bold.copyWith(
                          color: context.textColor,
                          fontSize: 13.sp,
                        ),
                      ),
                      const Spacer(),
                      _buildStatusPill(item.status, badgeColor),
                    ],
                  ),
                  SizedBox(height: 6.h),
                  Text(
                    item.locationName,
                    style: AppTextStyles.medium.copyWith(
                      color: context.textColor,
                      fontSize: 12.sp,
                    ),
                  ),
                  if (item.remarks.isNotEmpty) ...[
                    SizedBox(height: 4.h),
                    Text(
                      'Remarks: ${item.remarks}',
                      style: AppTextStyles.regular.copyWith(
                        color: context.textSecondaryColor,
                        fontSize: 11.sp,
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatusPill(String status, Color color) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 3.h),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: color.withValues(alpha: 0.3)),
      ),
      child: Text(
        status,
        style: AppTextStyles.bold.copyWith(
          color: color,
          fontSize: 9.sp,
        ),
      ),
    );
  }
}
