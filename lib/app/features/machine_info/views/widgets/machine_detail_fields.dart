import 'package:flutter/material.dart';

import '../../../../domain/entities/machine_entity.dart';
import '../../../../shared/theme/app_colors.dart';
import 'machine_detail_row.dart';

/// Builds the grouped field lists for machine detail sections.
class MachineDetailFields {
  MachineDetailFields._();

  static List<DetailField> identification(MachineEntity machine) {
    return <DetailField>[
      DetailField(Icons.business_rounded, Colors.blue,
          'Company', machine.companyName),
      DetailField(Icons.branding_watermark_rounded, Colors.orange,
          'Brand', machine.brandName),
      DetailField(Icons.category_rounded, Colors.indigo,
          'Machine Type', machine.machineTypeName),
      DetailField(Icons.grid_view_rounded, Colors.purple,
          'Category', machine.machineCategoryName),
      if (machine.machineSubCategoryName.isNotEmpty)
        DetailField(Icons.account_tree_rounded, const Color(0xFF7C4DFF),
            'Sub Category', machine.machineSubCategoryName),
      DetailField(Icons.tag_rounded, Colors.cyan,
          'Model No', machine.machineModelNo),
      DetailField(Icons.numbers_rounded, Colors.pink,
          'Machine Serial ID', machine.machineSerialId.toString()),
      if (machine.manufacturersSerialNumber.isNotEmpty)
        DetailField(Icons.confirmation_number_rounded,
            const Color(0xFFE91E63),
            "Manufacturer's Serial No",
            machine.manufacturersSerialNumber),
      if (machine.machineShortName.isNotEmpty)
        DetailField(Icons.short_text_rounded, const Color(0xFF00BCD4),
            'Short Name', machine.machineShortName),
    ];
  }

  static List<DetailField> technical(
    MachineEntity machine,
    String locationStr,
  ) {
    return <DetailField>[
      if (machine.stitchTypeName.isNotEmpty)
        DetailField(Icons.texture_rounded, const Color(0xFF4CAF50),
            'Stitch Type', machine.stitchTypeName),
      DetailField(Icons.location_on_rounded, Colors.red,
          'Machine Location', locationStr),
      DetailField(
        Icons.print_rounded,
        machine.printedStatusName.toLowerCase() == 'printed'
            ? AppColors.success
            : AppColors.warning,
        'Print Status',
        machine.printedStatusName,
      ),
    ];
  }

  static List<DetailField> service(MachineEntity machine) {
    return <DetailField>[
      DetailField(Icons.build_circle_rounded, Colors.deepOrange,
          'Preventive Schedule',
          '${machine.preventiveScheduleDays} Days'),
      DetailField(Icons.history_toggle_off_rounded, Colors.teal,
          'Last Preventive Service',
          machine.lastPreventiveServiceDate),
      DetailField(Icons.opacity_rounded, Colors.blueGrey,
          'Lubricant Frequency',
          '${machine.lubricantFrequencyDays} Days'),
      DetailField(Icons.water_drop_rounded, const Color(0xFF795548),
          'Lubricant Oil Type', machine.lubricantOilTypeName),
    ];
  }

  static List<DetailField> purchase(MachineEntity machine) {
    return <DetailField>[
      DetailField(Icons.shopping_bag_rounded, Colors.teal,
          'Purchase Type', machine.typeOfPurchaseName),
      DetailField(Icons.calendar_today_rounded, Colors.lightBlue,
          'Purchase / Rented Date', machine.purchaseOrRentedDate),
      DetailField(Icons.monetization_on_rounded, Colors.green,
          'Rate',
          machine.rate > 0
              ? machine.rate.toStringAsFixed(1)
              : 'N/A'),
      if (machine.transferredFrom.isNotEmpty)
        DetailField(Icons.move_up_rounded, Colors.amber,
            'Transferred From', machine.transferredFrom),
    ];
  }
}
