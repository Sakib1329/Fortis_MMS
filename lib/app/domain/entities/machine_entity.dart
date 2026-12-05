class MachineEntity {
  final int machineId;
  final String machineCode;
  final String machineName;
  final String machineShortName;
  final int companyMasterId;
  final String companyName;
  final int machineTypeId;
  final String machineTypeName;
  final int machineCategoryId;
  final String machineCategoryName;
  final int machineSubCategoryId;
  final String machineSubCategoryName;
  final int brandId;
  final String brandName;
  final int typeOfPurchaseId;
  final String typeOfPurchaseName;
  final int machineStatusId;
  final String machineStatusName;
  final int printedStatusId;
  final String printedStatusName;
  final int lubricantOilTypeId;
  final String lubricantOilTypeName;
  final int stitchTypeId;
  final String stitchTypeName;
  final int machineSerialId;
  final String machineModelNo;
  final String machineLocation;
  final double rate;
  final int preventiveScheduleDays;
  final String manufacturersSerialNumber;
  final int lubricantFrequencyDays;
  final String transferredFrom;
  final String purchaseOrRentedDate;
  final String lastPreventiveServiceDate;
  final bool isActive;
  final String remarks;
  final int locationId;
  final String locationName;
  final int totalRecords;
  final int totalPages;

  MachineEntity({
    required this.machineId,
    required this.machineCode,
    required this.machineName,
    required this.machineShortName,
    required this.companyMasterId,
    required this.companyName,
    required this.machineTypeId,
    required this.machineTypeName,
    required this.machineCategoryId,
    required this.machineCategoryName,
    required this.machineSubCategoryId,
    required this.machineSubCategoryName,
    required this.brandId,
    required this.brandName,
    required this.typeOfPurchaseId,
    required this.typeOfPurchaseName,
    required this.machineStatusId,
    required this.machineStatusName,
    required this.printedStatusId,
    required this.printedStatusName,
    required this.lubricantOilTypeId,
    required this.lubricantOilTypeName,
    required this.stitchTypeId,
    required this.stitchTypeName,
    required this.machineSerialId,
    required this.machineModelNo,
    required this.machineLocation,
    required this.rate,
    required this.preventiveScheduleDays,
    required this.manufacturersSerialNumber,
    required this.lubricantFrequencyDays,
    required this.transferredFrom,
    required this.purchaseOrRentedDate,
    required this.lastPreventiveServiceDate,
    required this.isActive,
    required this.remarks,
    required this.locationId,
    required this.locationName,
    required this.totalRecords,
    required this.totalPages,
  });
}

class MachineFilterOption {
  final int id;
  final String name;

  MachineFilterOption({required this.id, required this.name});
}

class MachineInfoData {
  final String err;
  final List<MachineEntity> machines;
  final Map<String, List<MachineFilterOption>> filterOptions;
  final int totalRecords;

  MachineInfoData({
    required this.err,
    required this.machines,
    required this.filterOptions,
    this.totalRecords = 0,
  });
}
