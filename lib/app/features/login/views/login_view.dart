import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../core/base/base_view.dart';
import '../../../shared/theme/app_colors.dart';
import '../../../shared/theme/app_text_styles.dart';
import '../../../shared/theme/app_theme.dart';
import '../controllers/login_controller.dart';
import 'widgets/login_form.dart';

class LoginView extends BaseView<LoginController> {
  const LoginView({super.key});

  @override
  Widget buildView(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      resizeToAvoidBottomInset: true,
      backgroundColor: context.scaffoldColor,
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: isDark
                ? [
                    AppColors.primaryDark,   // Deep Obsidian Maroon
                    AppColors.backgroundDark,
                    AppColors.backgroundDark,
                  ]
                : [
                    AppColors.primary,       // Brand Maroon
                    AppColors.backgroundLight,
                    AppColors.backgroundLight,
                  ],
            stops: const [0.0, 0.5, 1.0],
          ),
        ),
        child: SafeArea(
          bottom: false,
          child: LayoutBuilder(
            builder: (context, constraints) {
              return SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                child: ConstrainedBox(
                  constraints: BoxConstraints(minHeight: constraints.maxHeight),
                  child: IntrinsicHeight(
                    child: Column(
                      children: [
                        Expanded(
                          child: AnimatedBuilder(
                            animation: controller.animController,
                            builder: (context, child) {
                              final screenHeight = MediaQuery.of(context).size.height;
                              final initialY = screenHeight * controller.logoTranslate.value;
                              
                              return Transform.translate(
                                offset: Offset(0, initialY),
                                child: Center(
                                  child: FadeTransition(
                                    opacity: controller.logoFade,
                                    child: ScaleTransition(
                                      scale: controller.logoScale,
                                      child: Image.asset(
                                        'assets/images/Fortis Machine Management System.png',
                                        height: 150.h,
                                        fit: BoxFit.contain,
                                        color:  context.isDark?Colors.white:Colors.black,
                                      ),
                                    ),
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                        SizedBox(height: 20.h,),
                        SlideTransition(
                          position: controller.cardSlide,
                          child: Container(
                            width: double.infinity,
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                                colors: isDark
                                    ? [
                                        AppColors.velvetCharcoalMaroon, // Velvet charcoal-maroon
                                        Colors.black,                   // Solid black
                                      ]
                                    : [
                                        Colors.white,
                                        AppColors.softRoseMaroonAccent, // Beautiful soft rose-maroon card accent
                                      ],
                              ),
                              borderRadius: BorderRadius.vertical(
                                top: Radius.circular(40.r),
                              ),
                              border: Border(
                                top: BorderSide(color: context.borderColor, width: 1),
                              ),
                            ),
                            padding: EdgeInsets.fromLTRB(28.w, 40.h, 28.w, 40.h),
                            clipBehavior: Clip.antiAlias,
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
                                        ? AppColors.primary.withValues(alpha: 0.2)
                                        : AppColors.primary.withValues(alpha: 0.055),
                                  ),
                                ),
                                Positioned(
                                  right: -60.w,
                                  bottom: -60.h,
                                  child: Icon(
                                    Icons.settings,
                                    size: 260.r,
                                    color: isDark
                                        ? AppColors.primary.withValues(alpha: 0.2)
                                        : AppColors.primary.withValues(alpha: 0.055),
                                  ),
                                ),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.stretch,
                                  children: [
                                    FadeTransition(
                                      opacity: controller.contentFade,
                                      child: Column(
                                        children: [
                                          RichText(
                                            textAlign: TextAlign.center,
                                            text: TextSpan(
                                              style: AppTextStyles.bold.copyWith(
                                                fontSize: 28.sp,
                                                color: context.textColor,
                                                letterSpacing: 1.5,
                                              ),
                                              children: [
                                                const TextSpan(text: "Welcome "),
                                                TextSpan(
                                                  text: "Back",
                                                  style: AppTextStyles.bold.copyWith(
                                                    color: AppColors.primaryLight,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                          SizedBox(height: 5.h),
                                          Text(
                                            "Sign in to the Machine Management System",
                                            style: AppTextStyles.medium.copyWith(
                                              fontSize: 12.sp,
                                              color: context.textTertiaryColor,
                                              height: 1.5,
                                            ),
                                            textAlign: TextAlign.center,
                                          ),
                                        ],
                                      ),
                                    ),
                                    SizedBox(height: 35.h),
                                    const LoginForm(),

                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
