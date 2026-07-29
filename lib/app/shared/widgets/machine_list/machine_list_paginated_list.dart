import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../core/base/base_machine_list_controller.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_spacing.dart';
import '../../theme/app_text_styles.dart';
import '../../theme/app_theme.dart';
import '../app_shimmer.dart';
import 'machine_list_config.dart';
import 'machine_list_machine_card.dart';

class MachineListPaginatedList extends StatelessWidget {
  const MachineListPaginatedList({
    super.key,
    required this.controller,
    required this.config,
  });

  final BaseMachineListController controller;
  final MachineListConfig config;

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (controller.isInitialLoading.value) {
        return ListView.separated(
          physics: const NeverScrollableScrollPhysics(),
          itemCount: 6,
          separatorBuilder: (_, _) => SizedBox(height: AppSpacing.md.h),
          itemBuilder: (_, _) => const ListItemSkeleton(),
        );
      }
      if (controller.machines.isEmpty) {
        return Center(
          child: Text(
            config.emptyMessage,
            style: AppTextStyles.bodyMedium.copyWith(
              color: context.textSecondaryColor,
            ),
          ),
        );
      }

      return RefreshIndicator(
        onRefresh: () => controller.fetchMachines(isRefresh: true),
        color: AppColors.primary,
        child: ListView.separated(
          controller: controller.scrollController,
          physics: const AlwaysScrollableScrollPhysics(
            parent: BouncingScrollPhysics(),
          ),
          itemCount:
              controller.machines.length + (controller.hasMore.value ? 1 : 0),
          separatorBuilder: (_, _) => SizedBox(height: AppSpacing.md.h),
          itemBuilder: (context, index) {
            if (index == controller.machines.length) {
              return Padding(
                padding: EdgeInsets.symmetric(vertical: AppSpacing.base.h),
                child: const Center(
                  child: CircularProgressIndicator(color: AppColors.primary),
                ),
              );
            }
            return MachineListMachineCard(
              machine: controller.machines[index],
            );
          },
        ),
      );
    });
  }
}
