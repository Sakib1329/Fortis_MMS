import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';

import '../../../../shared/theme/app_colors.dart';
import '../../../../shared/theme/app_text_styles.dart';
import '../../controllers/scanner_allocation_controller.dart';

class ScannerDimOverlay extends StatelessWidget {
  const ScannerDimOverlay({super.key, required this.holeSize});

  final double holeSize;

  @override
  Widget build(BuildContext context) {
    return ClipPath(
      clipper: ScannerHoleClipper(holeSize),
      child: const ColoredBox(
        color: Color(0x99000000),
        child: SizedBox.expand(),
      ),
    );
  }
}

class ScannerHoleClipper extends CustomClipper<Path> {
  ScannerHoleClipper(this.holeSize);

  final double holeSize;

  @override
  Path getClip(Size size) {
    final outer = Path()..addRect(Rect.fromLTWH(0, 0, size.width, size.height));
    final holeRect = Rect.fromCenter(
      center: Offset(size.width / 2, size.height / 2),
      width: holeSize,
      height: holeSize,
    );
    final hole = Path()
      ..addRRect(RRect.fromRectAndRadius(holeRect, Radius.circular(20.w)));
    return Path.combine(PathOperation.difference, outer, hole);
  }

  @override
  bool shouldReclip(covariant ScannerHoleClipper old) =>
      old.holeSize != holeSize;
}

class ScannerFrame extends StatelessWidget {
  const ScannerFrame({
    super.key,
    required this.size,
    required this.animationController,
    required this.showLaser,
  });

  final double size;
  final AnimationController animationController;
  final bool showLaser;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.center,
      child: SizedBox(
        width: size,
        height: size,
        child: Stack(
          children: [
            RepaintBoundary(
              child: CustomPaint(
                size: Size(size, size),
                painter: ScannerFramePainter(color: AppColors.primary),
              ),
            ),
            if (showLaser)
              AnimatedBuilder(
                animation: animationController,
                builder: (context, child) {
                  return Positioned(
                    top: animationController.value * (size - 4),
                    left: 0,
                    right: 0,
                    child: child!,
                  );
                },
                child: Container(
                  height: 4,
                  decoration: BoxDecoration(
                    color: AppColors.primary,
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.primary.withValues(alpha: 0.6),
                        blurRadius: 8,
                        spreadRadius: 2,
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class ScannerFramePainter extends CustomPainter {
  ScannerFramePainter({required this.color});

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 4.w
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final double len = 40.w;
    final double r = 20.w;

    canvas.drawPath(
      Path()
        ..moveTo(0, len)
        ..lineTo(0, r)
        ..arcToPoint(Offset(r, 0), radius: Radius.circular(r))
        ..lineTo(len, 0),
      paint,
    );
    canvas.drawPath(
      Path()
        ..moveTo(size.width - len, 0)
        ..lineTo(size.width - r, 0)
        ..arcToPoint(Offset(size.width, r), radius: Radius.circular(r))
        ..lineTo(size.width, len),
      paint,
    );
    canvas.drawPath(
      Path()
        ..moveTo(size.width, size.height - len)
        ..lineTo(size.width, size.height - r)
        ..arcToPoint(
          Offset(size.width - r, size.height),
          radius: Radius.circular(r),
        )
        ..lineTo(size.width - len, size.height),
      paint,
    );
    canvas.drawPath(
      Path()
        ..moveTo(len, size.height)
        ..lineTo(r, size.height)
        ..arcToPoint(
          Offset(0, size.height - r),
          radius: Radius.circular(r),
        )
        ..lineTo(0, size.height - len),
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant ScannerFramePainter old) => old.color != color;
}

class ScannerInstructionBadge extends StatelessWidget {
  const ScannerInstructionBadge({super.key});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.bottomCenter,
      child: Padding(
        padding: EdgeInsets.only(bottom: 80.h),
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 12.h),
          decoration: BoxDecoration(
            color: Colors.black54,
            borderRadius: BorderRadius.circular(30.r),
            border: Border.all(color: Colors.white12),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.center_focus_weak_rounded,
                  color: Colors.white, size: 20.sp),
              SizedBox(width: 8.w),
              Text(
                'Align barcode within frame',
                style: AppTextStyles.semiBold.copyWith(
                  color: Colors.white,
                  fontSize: 14.sp,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class ScannerLoadingOverlay extends StatelessWidget {
  const ScannerLoadingOverlay({super.key, required this.controller});

  final ScannerAllocationController controller;

  @override
  Widget build(BuildContext context) {
    return Positioned.fill(
      child: ColoredBox(
        color: Colors.black87,
        child: Center(
          child: Container(
            margin: EdgeInsets.symmetric(horizontal: 40.w),
            padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 32.h),
            decoration: BoxDecoration(
              color: AppColors.primaryDark.withValues(alpha: 0.92),
              borderRadius: BorderRadius.circular(24.r),
              border: Border.all(
                color: AppColors.primary.withValues(alpha: 0.4),
                width: 1.5,
              ),
              boxShadow: [
                BoxShadow(
                  color: AppColors.primary.withValues(alpha: 0.25),
                  blurRadius: 24,
                  spreadRadius: 2,
                ),
              ],
            ),
            child: Obx(
              () => Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  LoadingAnimationWidget.staggeredDotsWave(
                    color: Colors.white,
                    size: 48.w,
                  ),
                  SizedBox(height: 24.h),
                  Text(
                    'Fetching Machine Details...',
                    style: AppTextStyles.bold.copyWith(
                      color: Colors.white,
                      fontSize: 16.sp,
                      decoration: TextDecoration.none,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  if (controller.scannedCode.value != null) ...[
                    SizedBox(height: 12.h),
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 16.w,
                        vertical: 8.h,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white10,
                        borderRadius: BorderRadius.circular(12.r),
                      ),
                      child: Text(
                        controller.scannedCode.value!,
                        style: AppTextStyles.bold.copyWith(
                          color: AppColors.primaryLight,
                          fontSize: 15.sp,
                          letterSpacing: 1.5,
                          decoration: TextDecoration.none,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
