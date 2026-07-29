import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

import '../../../core/base/base_controller.dart';
import '../../../routes/app_routes.dart';
import 'machine_allocation_controller.dart';

class ScannerAllocationController extends BaseController
    with GetSingleTickerProviderStateMixin {
  final bool showBulkRouteOnSuccess;

  ScannerAllocationController({this.showBulkRouteOnSuccess = false});

  final MachineAllocationController allocationController = Get.find();

  late final MobileScannerController scannerController;
  late final AnimationController laserAnimController;

  final isProcessing = false.obs;
  final scannedCode = RxnString();

  String? _lastScannedCode;
  DateTime? _lastScanTime;

  @override
  void onInit() {
    super.onInit();
    scannerController = MobileScannerController(
      detectionSpeed: DetectionSpeed.noDuplicates,
      formats: const [
        BarcodeFormat.qrCode,
        BarcodeFormat.code128,
        BarcodeFormat.code39,
        BarcodeFormat.code93,
        BarcodeFormat.ean13,
        BarcodeFormat.ean8,
        BarcodeFormat.dataMatrix,
      ],
    );
    laserAnimController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);
  }

  void onDetect(BarcodeCapture capture) {
    if (isProcessing.value) return;

    final rawValue = capture.barcodes.firstOrNull?.rawValue;
    if (rawValue == null || rawValue.isEmpty) return;

    final now = DateTime.now();
    if (rawValue == _lastScannedCode &&
        _lastScanTime != null &&
        now.difference(_lastScanTime!) < const Duration(seconds: 3)) {
      return;
    }

    _lastScannedCode = rawValue;
    _lastScanTime = now;
    isProcessing.value = true;
    scannedCode.value = rawValue;

    laserAnimController.stop();
    scannerController.stop();
    _performLookup(rawValue);
  }

  Future<void> _performLookup(String serialId) async {
    await runAsync(() async {
      // Disable the toast during the lookup to prevent Dialog route conflict with Get.back()
      final success = await allocationController.fetchMachineBySerial(
        serialId,
        showToast: false,
      );

      if (success) {
        if (showBulkRouteOnSuccess) {
          Get.offNamed(AppRoutes.bulkAllocation);
        } else {
          Get.back(result: true);
        }
      } else {
        resetScanner();
      }
    }, showLoading: false);
  }

  void resetScanner() {
    isProcessing.value = false;
    scannedCode.value = null;
    laserAnimController.repeat(reverse: true);
    scannerController.start();
  }

  @override
  void onClose() {
    laserAnimController.dispose();
    scannerController.dispose();
    super.onClose();
  }
}
