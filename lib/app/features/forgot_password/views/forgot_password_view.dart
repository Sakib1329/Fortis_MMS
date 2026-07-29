import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../config/app_assets.dart';
import '../../../core/base/base_view.dart';
import '../../../shared/theme/app_colors.dart';
import '../../../shared/theme/app_theme.dart';
import '../controllers/forgot_password_controller.dart';
import 'widgets/forgot_password_body.dart';

class ForgotPasswordView extends BaseView<ForgotPasswordController> {
  const ForgotPasswordView({super.key});

  @override
  Widget buildView(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      resizeToAvoidBottomInset: true,
      backgroundColor: context.scaffoldColor,
      body: Stack(
        children: [
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: isDark
                    ? [
                        AppColors.primaryDark,
                        AppColors.backgroundDark,
                        AppColors.backgroundDark,
                      ]
                    : [
                        AppColors.primary,
                        AppColors.backgroundLight,
                        AppColors.backgroundLight,
                      ],
                stops: const [0.0, 0.5, 1.0],
              ),
            ),
            child: SafeArea(
              bottom: false,
              child: Column(
                children: [
                  SizedBox(height: 20.h,),
                  Center(
                    child: Image.asset(
                      AppAssets.forgotPass,
                      height: 150.h,
                      fit: BoxFit.contain,
                      color: isDark ? Colors.white : Colors.black,
                    ),
                  ),
                  SizedBox(height: 30.h,),
                  Expanded(
                    flex: 65,
                    child: Container(
                      width: double.infinity,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: isDark
                              ? [
                                  AppColors.velvetCharcoalMaroon,
                                  Colors.black,
                                ]
                              : [
                                  Colors.white,
                                  AppColors.softRoseMaroonAccent,
                                ],
                        ),
                        borderRadius: BorderRadius.vertical(
                          top: Radius.circular(40.r),
                        ),
                        border: Border(
                          top: BorderSide(
                            color: context.borderColor,
                            width: 1,
                          ),
                        ),
                      ),
                      padding: EdgeInsets.fromLTRB(28.w, 40.h, 28.w, 40.h),
                      clipBehavior: Clip.antiAlias,
                      child: LayoutBuilder(
                        builder: (context, constraints) {
                          return SingleChildScrollView(
                            physics: const BouncingScrollPhysics(),
                            child: ConstrainedBox(
                              constraints: BoxConstraints(
                                minHeight: constraints.maxHeight,
                              ),
                              child: IntrinsicHeight(
                                child: Stack(
                                  clipBehavior: Clip.none,
                                  children: [
                                    Positioned(
                                      left: -50.w,
                                      top: -50.h,
                                      child: Icon(
                                        Icons.settings,
                                        size: 200.r,
                                        color: isDark
                                            ? AppColors.primary
                                                .withValues(alpha: 0.2)
                                            : AppColors.primary
                                                .withValues(alpha: 0.055),
                                      ),
                                    ),
                                    Positioned(
                                      right: -60.w,
                                      bottom: -60.h,
                                      child: Icon(
                                        Icons.settings,
                                        size: 260.r,
                                        color: isDark
                                            ? AppColors.primary
                                                .withValues(alpha: 0.2)
                                            : AppColors.primary
                                                .withValues(alpha: 0.055),
                                      ),
                                    ),
                                    const ForgotPasswordBody(),
                                  ],
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          SafeArea(
            child: Padding(
              padding: EdgeInsets.only(left: 8.w, top: 4.h),
              child: IconButton(
                icon: const Icon(
                  Icons.arrow_back_ios_new_rounded,
                  color: Colors.white,
                ),
                onPressed: () => Get.back(),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
