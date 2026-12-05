import '../../../domain/entities/machine_entity.dart';

int _toInt(dynamic value) {
  if (value == null) return 0;
  if (value is int) return value;
  if (value is double) return value.toInt();
  return int.tryParse(value.toString()) ?? 0;
}

class MachineModel extends MachineEntity {
  MachineModel({
    required super.machineId,
    required super.machineCode,
    required super.machineName,
    required super.machineShortName,
    required super.companyMasterId,
    required super.companyName,
    required super.machineTypeId,
    required super.machineTypeName,
    required super.machineCategoryId,
    required super.machineCategoryName,
    required super.machineSubCategoryId,
    required super.machineSubCategoryName,
    required super.brandId,
    required super.brandName,
    required super.typeOfPurchaseId,
    required super.typeOfPurchaseName,
    required super.machineStatusId,
    required super.machineStatusName,
    required super.printedStatusId,
    required super.printedStatusName,
    required super.lubricantOilTypeId,
    required super.lubricantOilTypeName,
    required super.stitchTypeId,
    required super.stitchTypeName,
    required super.machineSerialId,
    required super.machineModelNo,
    required super.machineLocation,
    required super.rate,
    required super.preventiveScheduleDays,
    required super.manufacturersSerialNumber,
    required super.lubricantFrequencyDays,
    required super.transferredFrom,
    required super.purchaseOrRentedDate,
    required super.lastPreventiveServiceDate,
    required super.isActive,
    required super.remarks,
    required super.locationId,
    required super.locationName,
    required super.totalRecords,
    required super.totalPages,
  });

  factory MachineModel.fromJson(Map<String, dynamic> json) {
    return MachineModel(
      machineId: _toInt(json['MachineID']),
      machineCode: json['MachineCode']?.toString() ?? '',
      machineName: json['MachineName']?.toString() ?? '',
      machineShortName: json['MachineShortName']?.toString() ?? '',
      companyMasterId: _toInt(json['CompanyMasterID']),
      companyName: json['CompanyName']?.toString() ?? '',
      machineTypeId: _toInt(json['MachineTypeID']),
      machineTypeName: json['MachineTypeName']?.toString() ?? '',
      machineCategoryId: _toInt(json['MachineCategoryID']),
      machineCategoryName: json['MachineCategoryName']?.toString() ?? '',
      machineSubCategoryId: _toInt(json['MachineSubCategoryID']),
      machineSubCategoryName: json['MachineSubCategoryName']?.toString() ?? '',
      brandId: _toInt(json['BrandID']),
      brandName: json['BrandName']?.toString() ?? '',
      typeOfPurchaseId: _toInt(json['TypeOfPurchaseID']),
      typeOfPurchaseName: json['TypeOfPurchaseName']?.toString() ?? '',
      machineStatusId: _toInt(json['MachineStatusID']),
      machineStatusName: json['MachineStatusName']?.toString() ?? '',
      printedStatusId: _toInt(json['PrintedStatusID']),
      printedStatusName: json['PrintedStatusName']?.toString() ?? '',
      lubricantOilTypeId: _toInt(json['LubricantOilTupeID']),
      lubricantOilTypeName: json['LubricantOilTypeName']?.toString() ?? '',
      stitchTypeId: _toInt(json['StitchTypeID']),
      stitchTypeName: json['StitchTypeName']?.toString() ?? '',
      machineSerialId: _toInt(json['MachineSerialID']),
      machineModelNo: json['MachineModelNo']?.toString() ?? '',
      machineLocation: json['MachineLocation']?.toString() ?? '',
      rate: (json['Rate'] as num?)?.toDouble() ?? 0.0,
      preventiveScheduleDays: _toInt(json['PreventiveScheduleDays']),
      manufacturersSerialNumber: json['ManufacturersSerialNumber']?.toString() ?? '',
      lubricantFrequencyDays: _toInt(json['LubricantFrequencyDays']),
      transferredFrom: json['TransferredFrom']?.toString() ?? '',
      purchaseOrRentedDate: json['PurchaseOrRentedDate']?.toString() ?? '',
      lastPreventiveServiceDate: json['LastPreventiveServiceDate']?.toString() ?? '',
      isActive: json['IsActive'] as bool? ?? false,
      remarks: json['Remarks']?.toString() ?? '',
      locationId: _toInt(json['LocationID']),
      locationName: json['LocationName']?.toString() ?? '',
      totalRecords: _toInt(json['TotalRecords']),
      totalPages: _toInt(json['TotalPages']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'MachineID': machineId,
      'MachineCode': machineCode,
      'MachineName': machineName,
      'MachineShortName': machineShortName,
      'CompanyMasterID': companyMasterId,
      'CompanyName': companyName,
      'MachineTypeID': machineTypeId,
      'MachineTypeName': machineTypeName,
      'MachineCategoryID': machineCategoryId,
      'MachineCategoryName': machineCategoryName,
      'MachineSubCategoryID': machineSubCategoryId,
      'MachineSubCategoryName': machineSubCategoryName,
      'BrandID': brandId,
      'BrandName': brandName,
      'TypeOfPurchaseID': typeOfPurchaseId,
      'TypeOfPurchaseName': typeOfPurchaseName,
      'MachineStatusID': machineStatusId,
      'MachineStatusName': machineStatusName,
      'PrintedStatusID': printedStatusId,
      'PrintedStatusName': printedStatusName,
      'LubricantOilTupeID': lubricantOilTypeId,
      'LubricantOilTypeName': lubricantOilTypeName,
      'StitchTypeID': stitchTypeId,
      'StitchTypeName': stitchTypeName,
      'MachineSerialID': machineSerialId,
      'MachineModelNo': machineModelNo,
      'MachineLocation': machineLocation,
      'Rate': rate,
      'PreventiveScheduleDays': preventiveScheduleDays,
      'ManufacturersSerialNumber': manufacturersSerialNumber,
      'LubricantFrequencyDays': lubricantFrequencyDays,
      'TransferredFrom': transferredFrom,
      'PurchaseOrRentedDate': purchaseOrRentedDate,
      'LastPreventiveServiceDate': lastPreventiveServiceDate,
      'IsActive': isActive,
      'Remarks': remarks,
      'LocationID': locationId,
      'LocationName': locationName,
      'TotalRecords': totalRecords,
      'TotalPages': totalPages,
    };
  }
}

class MachineFilterOptionModel extends MachineFilterOption {
  MachineFilterOptionModel({required super.id, required super.name});

  factory MachineFilterOptionModel.fromJson(Map<String, dynamic> json) {
    return MachineFilterOptionModel(
      id: _toInt(json['ID']),
      name: json['Name']?.toString() ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'ID': id,
      'Name': name,
    };
  }
}

class MachineInfoResponse extends MachineInfoData {
  MachineInfoResponse({
    required super.err,
    required super.machines,
    required super.filterOptions,
    super.totalRecords,
  });

  factory MachineInfoResponse.fromJson(Map<String, dynamic> json) {
    final errorTable = json['Table'] as List<dynamic>?;
    final err = errorTable != null && errorTable.isNotEmpty
        ? errorTable[0]['err']?.toString() ?? '0'
        : '0';

    final machines = (json['Table1'] as List<dynamic>? ?? [])
        .map((e) => MachineModel.fromJson(e as Map<String, dynamic>))
        .toList();

    // TotalRecords is returned on every row by the API — read it from the first
    final int totalRecords = machines.isNotEmpty
        ? machines.first.totalRecords
        : 0;

    final filterOptions = <String, List<MachineFilterOptionModel>>{};
    
    final tableKeys = {
      'CompanyMasterID': 'Table2',
      'MachineTypeID': 'Table3',
      'MachineCategoryID': 'Table4',
      'MachineSubCategoryID': 'Table5',
      'BrandID': 'Table6',
      'TypeOfPurchaseID': 'Table7',
      'MachineStatusID': 'Table8',
      'LocationID': 'Table12',
    };

    tableKeys.forEach((key, tableName) {
      final list = json[tableName] as List<dynamic>?;
      if (list != null) {
        filterOptions[key] = list
            .map((e) => MachineFilterOptionModel.fromJson(e as Map<String, dynamic>))
            .toList();
      }
    });

    return MachineInfoResponse(
      err: err,
      machines: machines,
      filterOptions: filterOptions,
      totalRecords: totalRecords,
    );
  }
}
