import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/base/base_machine_list_controller.dart';
import '../../theme/app_spacing.dart';
import 'machine_list_active_filters.dart';
import 'machine_list_config.dart';
import 'machine_list_header.dart';
import 'machine_list_paginated_list.dart';
import 'machine_list_search_row.dart';

class MachineListBody extends StatelessWidget {
  const MachineListBody({
    super.key,
    required this.controller,
    required this.config,
  });

  final BaseMachineListController controller;
  final MachineListConfig config;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: AppSpacing.base.w,
        vertical: AppSpacing.md.h,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          MachineListSearchRow(controller: controller, config: config),
          SizedBox(height: AppSpacing.md.h),
          MachineListActiveFilters(controller: controller),
          SizedBox(height: AppSpacing.md.h),
          MachineListHeader(controller: controller, config: config),
          SizedBox(height: AppSpacing.md.h),
          Expanded(
            child: MachineListPaginatedList(
              controller: controller,
              config: config,
            ),
          ),
        ],
      ),
    );
  }
}
