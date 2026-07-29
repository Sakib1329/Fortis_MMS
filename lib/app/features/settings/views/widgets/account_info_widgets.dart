import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../config/app_config.dart';
import '../../../../domain/entities/user_entity.dart';
import '../../../../shared/theme/app_colors.dart';
import '../../../../shared/theme/app_text_styles.dart';
import '../../../../shared/theme/app_theme.dart';
import '../../../../shared/widgets/app_image.dart';

String buildAccountImageUrl(String photoPath) {
  if (photoPath.isEmpty) return '';
  if (photoPath.startsWith('http')) return photoPath;
  final base = AppConfig.instance.baseUrl;
  final path = photoPath.startsWith('/') ? photoPath.substring(1) : photoPath;
  return base.endsWith('/') ? '$base$path' : '$base/$path';
}

String buildAccountInitials(String fullName) {
  if (fullName.isEmpty) return '?';
  return fullName
      .trim()
      .split(' ')
      .map((e) => e.isNotEmpty ? e[0] : '')
      .take(2)
      .join()
      .toUpperCase();
}

/// Gradient profile hero — matches [SettingsProfileCard] on the settings screen.
class AccountProfileHero extends StatelessWidget {
  const AccountProfileHero({
    super.key,
    required this.user,
    required this.isDark,
  });

  final UserEntity user;
  final bool isDark;

  @override
  Widget build(BuildContext context) {
    final imageUrl = buildAccountImageUrl(user.photoPath);
    final initials = buildAccountInitials(user.fullName);

    return Container(
      padding: EdgeInsets.all(20.r),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: isDark
              ? [AppColors.primaryDark, AppColors.velvetCharcoalMaroon]
              : [AppColors.primary, AppColors.primaryDark],
        ),
        borderRadius: BorderRadius.circular(24.r),
        boxShadow: [
          BoxShadow(
            color: AppColors.primaryDark.withValues(alpha: 0.28),
            blurRadius: 16,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          _AccountAvatar(
            photoPath: user.photoPath,
            imageUrl: imageUrl,
            initials: initials,
          ),
          SizedBox(width: 18.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  user.fullName.isNotEmpty ? user.fullName : 'Unknown User',
                  style: AppTextStyles.bold.copyWith(
                    color: Colors.white,
                    fontSize: 18.sp,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                SizedBox(height: 8.h),
                if (user.designation.isNotEmpty)
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 10.w,
                      vertical: 4.h,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white24,
                      borderRadius: BorderRadius.circular(20.r),
                    ),
                    child: Text(
                      user.designation,
                      style: AppTextStyles.medium.copyWith(
                        color: Colors.white,
                        fontSize: 13.sp,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                SizedBox(height: 8.h),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _AccountAvatar extends StatelessWidget {
  const _AccountAvatar({
    required this.photoPath,
    required this.imageUrl,
    required this.initials,
  });

  final String photoPath;
  final String imageUrl;
  final String initials;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: Colors.white38, width: 2.5),
        boxShadow: const [
          BoxShadow(
            color: Colors.black26,
            blurRadius: 8,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: ClipOval(
        child: photoPath.isNotEmpty
            ? AppImage(
                url: imageUrl,
                width: 72.r,
                height: 72.r,
                fit: BoxFit.cover,
                placeholder: SizedBox(
                  width: 72.r,
                  height: 72.r,
                  child: const Center(
                    child: CircularProgressIndicator(
                      color: Colors.white,
                      strokeWidth: 2,
                    ),
                  ),
                ),
                errorWidget: _InitialsAvatar(initials: initials),
              )
            : _InitialsAvatar(initials: initials),
      ),
    );
  }
}

class _InitialsAvatar extends StatelessWidget {
  const _InitialsAvatar({required this.initials});

  final String initials;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 72.r,
      height: 72.r,
      color: Colors.white24,
      alignment: Alignment.center,
      child: Text(
        initials,
        style: AppTextStyles.bold.copyWith(
          color: Colors.white,
          fontSize: 24.sp,
        ),
      ),
    );
  }
}

class AccountInfoSectionTitle extends StatelessWidget {
  const AccountInfoSectionTitle({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: 10.h),
      child: Text(
        title,
        style: AppTextStyles.semiBold.copyWith(
          color: context.textSecondaryColor,
          fontSize: 13.sp,
          letterSpacing: 0.3,
        ),
      ),
    );
  }
}

/// Detail row — aligned with machine detail screen styling.
class AccountDetailRow extends StatelessWidget {
  const AccountDetailRow({
    super.key,
    required this.icon,
    required this.iconColor,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final Color iconColor;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final displayValue = value.isEmpty ? 'N/A' : value;

    return Container(
      margin: EdgeInsets.only(bottom: 12.h),
      padding: EdgeInsets.all(14.r),
      decoration: BoxDecoration(
        color: context.surfaceColor,
        borderRadius: BorderRadius.circular(14.r),
        border: Border.all(
          color: context.borderColor.withValues(alpha: 0.25),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: EdgeInsets.all(10.r),
            decoration: BoxDecoration(
              color: iconColor.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(12.r),
            ),
            child: Icon(icon, color: iconColor, size: 20.sp),
          ),
          SizedBox(width: 14.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: AppTextStyles.medium.copyWith(
                    color: context.textTertiaryColor,
                    fontSize: 12.sp,
                  ),
                ),
                SizedBox(height: 4.h),
                Text(
                  displayValue,
                  style: AppTextStyles.semiBold.copyWith(
                    color: context.textColor,
                    fontSize: 14.sp,
                    height: 1.35,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
