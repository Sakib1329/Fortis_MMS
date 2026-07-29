import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../core/base/base_view.dart';
import '../../../shared/theme/app_colors.dart';
import '../../../shared/theme/app_text_styles.dart';
import '../../../shared/theme/app_theme.dart';
import '../controllers/machine_detail_controller.dart';
import 'widgets/machine_detail_fields.dart';
import 'widgets/machine_detail_header.dart';
import 'widgets/machine_detail_row.dart';

class MachineDetailView extends BaseView<MachineDetailController> {
  const MachineDetailView({super.key});

  @override
  bool get wrapWithScaffold => true;

  @override
  PreferredSizeWidget? buildAppBar(BuildContext context) {
    return AppBar(
      title: Text(
        'Machine Details',
        style: AppTextStyles.bold.copyWith(
          color: context.textColor,
          fontSize: 18.sp,
        ),
      ),
      leading: IconButton(
        icon: Icon(Icons.arrow_back_rounded, color: context.textColor),
        onPressed: () => Get.back(),
      ),
    );
  }

  @override
  Widget buildView(BuildContext context) {
    return Obx(() {
      final machine = controller.machine.value;
      if (machine == null) {
        return const Center(child: CircularProgressIndicator());
      }

      final status = machine.machineStatusName;
      final statusColor = status.toLowerCase() == 'active'
          ? AppColors.success
          : status.toLowerCase() == 'available'
              ? AppColors.info
              : AppColors.warning;
      final locationStr = machine.locationName.isNotEmpty
          ? machine.locationName
          : (machine.machineLocation.isNotEmpty
              ? machine.machineLocation
              : 'Unallocated');

      return SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: EdgeInsets.fromLTRB(16.w, 8.h, 16.w, 24.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            MachineDetailHeader(
              machineCode: machine.machineCode,
              machineName: machine.machineName,
              machineSubCategoryName: machine.machineSubCategoryName,
              status: status,
              statusColor: statusColor,
            ),
            SizedBox(height: 20.h),
            _section(context, 'Machine Identification',
                MachineDetailFields.identification(machine)),
            _section(context, 'Technical Details',
                MachineDetailFields.technical(machine, locationStr)),
            _section(context, 'Service & Maintenance',
                MachineDetailFields.service(machine)),
            _section(context, 'Purchase & Transfer',
                MachineDetailFields.purchase(machine)),
            if (machine.remarks.isNotEmpty) ...[
              SizedBox(height: 20.h),
              const MachineDetailSectionHeader('Remarks'),
              SizedBox(height: 10.h),
              MachineDetailRemarks(machine.remarks),
            ],
          ],
        ),
      );
    });
  }

  Widget _section(
    BuildContext context,
    String title,
    List<DetailField> fields,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        MachineDetailSectionHeader(title),
        SizedBox(height: 10.h),
        ...fields.map((f) => MachineDetailRow(f)),
        SizedBox(height: 16.h),
      ],
    );
  }
}
