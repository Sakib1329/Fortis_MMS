import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
import '../../shared/theme/app_colors.dart';
import '../../shared/theme/app_text_styles.dart';

class AppToaster {
  static Timer? _timer;

  static void _showPopup({
    required String title,
    required String message,
    required Color color,
    required IconData icon,
    String? lottieAsset,
    Duration duration = const Duration(seconds: 4),
  }) {
    final context = Get.context;
    if (context == null) return;

    // Remove any currently displayed dialog/overlay
    if (Get.isDialogOpen ?? false) {
      Get.back();
    }

    _timer?.cancel();

    Get.dialog(
      Scaffold(
        backgroundColor: Colors.black.withValues(alpha: 0.85),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Lottie or Icon Section
              TweenAnimationBuilder<double>(
                duration: const Duration(milliseconds: 600),
                tween: Tween(begin: 0.0, end: 1.0),
                curve: Curves.easeOutBack,
                builder: (context, value, child) {
                  return Transform.scale(scale: value, child: child);
                },
                child: lottieAsset != null
                    ? SizedBox(
                        height: 200.h,
                        child: Lottie.asset(
                          lottieAsset,
                          repeat: false,
                          backgroundLoading: true,
                        ),
                      )
                    : Container(
                        padding: EdgeInsets.all(30.r),
                        decoration: BoxDecoration(
                          color: color.withValues(alpha: 0.15),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(icon, color: color, size: 80.sp),
                      ),
              ),
              
              SizedBox(height: 20.h),

              // Text Section with staggered animation
              TweenAnimationBuilder<double>(
                duration: const Duration(milliseconds: 800),
                tween: Tween(begin: 0.0, end: 1.0),
                curve: Curves.easeOutCubic,
                builder: (context, value, child) {
                  return Opacity(
                    opacity: value,
                    child: Transform.translate(
                      offset: Offset(0, 30 * (1 - value)),
                      child: child,
                    ),
                  );
                },
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 45.w),
                  child: Column(
                    children: [
                      Text(
                        title.toUpperCase(),
                        style: AppTextStyles.bold.copyWith(
                          fontSize: 26.sp,
                          color: Colors.white,
                          letterSpacing: 2.5,
                          height: 1.2,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      SizedBox(height: 12.h),
                      Container(
                        width: 40.w,
                        height: 2.h,
                        decoration: BoxDecoration(
                          color: color.withValues(alpha: 0.5),
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      SizedBox(height: 16.h),
                      Text(
                        message,
                        style: TextStyle(
                          fontSize: 15.sp,
                          color: Colors.white.withValues(alpha: 0.7),
                          height: 1.6,
                          fontWeight: FontWeight.w300,
                          letterSpacing: 0.3,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
              ),
              
              SizedBox(height: 80.h),
            ],
          ),
        ),
      ),
      barrierDismissible: true,
      useSafeArea: false,
    );

    // Auto close after duration with timer management
    _timer = Timer(duration, () {
      if (Get.isDialogOpen ?? false) {
        Get.back();
      }
    });
  }

  static void showSuccess(String message, {String title = "Success"}) {
    _showPopup(
      title: title,
      message: message,
      color: Colors.green.shade600,
      icon: Icons.check_circle_rounded,
      lottieAsset: 'assets/animations/Success.json',
      duration: const Duration(seconds: 3),
    );
  }

  static void showError(String message, {String title = "Error"}) {
    _showPopup(
      title: title,
      message: message,
      color: Colors.red.shade600,
      icon: Icons.error_outline_rounded,
      duration: const Duration(milliseconds: 800),
    );
  }

  static void showWarning(String message, {String title = "Warning"}) {
    _showPopup(
      title: title,
      message: message,
      color: Colors.orange.shade700,
      icon: Icons.warning_amber_rounded,
      duration: const Duration(milliseconds: 1000),
    );
  }

  static void showInfo(String message, {String title = "Info"}) {
    _showPopup(
      title: title,
      message: message,
      color: AppColors.primary,
      icon: Icons.info_outline_rounded,
    );
  }
}
