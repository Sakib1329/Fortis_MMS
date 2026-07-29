import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

import '../../../core/base/base_view.dart';
import '../../../shared/theme/app_text_styles.dart';
import '../controllers/scanner_allocation_controller.dart';
import 'widgets/scanner_overlay_widgets.dart';

class ScannerView extends BaseView<ScannerAllocationController> {
  const ScannerView({super.key});

  @override
  bool get wrapWithScaffold => true;

  @override
  Color? get backgroundColor => Colors.black;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      backgroundColor: backgroundColor,
      appBar: buildAppBar(context),
      body: buildView(context),
    );
  }

  @override
  PreferredSizeWidget? buildAppBar(BuildContext context) {
    return AppBar(
      title: Text(
        'Scan Barcode',
        style: AppTextStyles.bold.copyWith(
          color: Colors.white,
          fontSize: 18.sp,
        ),
      ),
      backgroundColor: Colors.transparent,
      elevation: 0,
      iconTheme: const IconThemeData(color: Colors.white),
      actions: [
        ValueListenableBuilder(
          valueListenable: controller.scannerController,
          builder: (context, state, _) {
            final (IconData icon, Color color) = switch (state.torchState) {
              TorchState.on => (Icons.flash_on, Colors.amber),
              TorchState.auto => (Icons.flash_auto, Colors.amber),
              TorchState.unavailable => (Icons.flash_off, Colors.grey),
              _ => (Icons.flash_off, Colors.white),
            };
            return IconButton(
              icon: Icon(icon, color: color),
              onPressed: controller.scannerController.toggleTorch,
            );
          },
        ),
      ],
    );
  }

  @override
  Widget buildView(BuildContext context) {
    final scanWindowSize = 260.w;

    return LayoutBuilder(
      builder: (context, constraints) {
        final double left = (constraints.maxWidth - scanWindowSize) / 2;
        final double top = (constraints.maxHeight - scanWindowSize) / 2;
        final scanWindowRect =
            Rect.fromLTWH(left, top, scanWindowSize, scanWindowSize);

        return Stack(
          children: [
            MobileScanner(
              controller: controller.scannerController,
              onDetect: controller.onDetect,
              scanWindow: scanWindowRect,
            ),
            ScannerDimOverlay(holeSize: scanWindowSize),
            Obx(
              () => ScannerFrame(
                size: scanWindowSize,
                animationController: controller.laserAnimController,
                showLaser: !controller.isProcessing.value,
              ),
            ),
            Obx(
              () => controller.isProcessing.value
                  ? const SizedBox.shrink()
                  : const ScannerInstructionBadge(),
            ),
            Obx(
              () => controller.isProcessing.value
                  ? ScannerLoadingOverlay(controller: controller)
                  : const SizedBox.shrink(),
            ),
          ],
        );
      },
    );
  }
}
