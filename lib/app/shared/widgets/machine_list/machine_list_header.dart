import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../core/base/base_machine_list_controller.dart';
import '../../theme/app_text_styles.dart';
import '../../theme/app_theme.dart';
import 'machine_list_config.dart';

class MachineListHeader extends StatelessWidget {
  const MachineListHeader({
    super.key,
    required this.controller,
    required this.config,
  });

  final BaseMachineListController controller;
  final MachineListConfig config;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          config.listTitle,
          style: AppTextStyles.bold.copyWith(
            color: context.textColor,
            fontSize: 18.sp,
          ),
        ),
        Obx(() {
          var count = 0;
          if (controller.machines.isNotEmpty) {
            count = controller.machines.first.totalRecords;
          }
          return Text(
            '$count Total',
            style: AppTextStyles.medium.copyWith(
              color: context.textSecondaryColor,
              fontSize: 13.sp,
            ),
          );
        }),
      ],
    );
  }
}
