import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../shared/theme/app_colors.dart';
import '../../../../shared/theme/app_text_styles.dart';
import '../../../../shared/theme/app_theme.dart';

class FilterDropdownField extends StatelessWidget {
  const FilterDropdownField({
    super.key,
    required this.label,
    required this.value,
    required this.hint,
    this.onTap,
    this.onClear,
  });

  final String label;
  final String? value;
  final String hint;
  final VoidCallback? onTap;
  final VoidCallback? onClear;

  @override
  Widget build(BuildContext context) {
    final hasValue = value != null && value!.isNotEmpty;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: AppTextStyles.semiBold.copyWith(
            color: context.textColor,
            fontSize: 13.sp,
          ),
        ),
        SizedBox(height: 6.h),
        Material(
          color: context.fieldBackgroundColor,
          borderRadius: BorderRadius.circular(12.r),
          child: InkWell(
            onTap: onTap,
            borderRadius: BorderRadius.circular(12.r),
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 14.h),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12.r),
                border: Border.all(
                  color: hasValue
                      ? AppColors.primary.withValues(alpha: 0.4)
                      : context.borderColor.withValues(alpha: 0.5),
                ),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      hasValue ? value! : hint,
                      style: AppTextStyles.regular.copyWith(
                        color: hasValue
                            ? context.textColor
                            : context.textTertiaryColor,
                        fontSize: 14.sp,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  if (onClear != null)
                    GestureDetector(
                      onTap: onClear,
                      child: Padding(
                        padding: EdgeInsets.only(right: 4.w),
                        child: Icon(
                          Icons.close_rounded,
                          size: 18.sp,
                          color: context.textTertiaryColor,
                        ),
                      ),
                    ),
                  Icon(
                    Icons.keyboard_arrow_down_rounded,
                    color: context.textTertiaryColor,
                    size: 22.sp,
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
