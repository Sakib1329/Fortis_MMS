import '../../../domain/entities/machine_entity.dart';

String machineListFilterDisplayName(String key) {
  switch (key) {
    case 'CompanyMasterID':
      return 'Company';
    case 'MachineTypeID':
      return 'Machine Type';
    case 'MachineCategoryID':
      return 'Category';
    case 'MachineSubCategoryID':
      return 'Subcategory';
    case 'BrandID':
      return 'Brand';
    case 'TypeOfPurchaseID':
      return 'Purchase Type';
    case 'MachineStatusID':
      return 'Status';
    case 'LocationID':
      return 'Location';
    default:
      return key;
  }
}

String machineListOptionName(
  String key,
  String id,
  Map<String, List<MachineFilterOption>> options,
) {
  final list = options[key];
  if (list == null) return id;
  for (final option in list) {
    if (option.id.toString() == id) {
      return option.name;
    }
  }
  return id;
}
