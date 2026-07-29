import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../domain/entities/machine_entity.dart';
import '../../../../shared/theme/app_colors.dart';
import '../../../../shared/theme/app_text_styles.dart';
import '../../../../shared/theme/app_theme.dart';

class FilterOptionBottomSheet extends StatefulWidget {
  const FilterOptionBottomSheet({
    super.key,
    required this.title,
    required this.icon,
    required this.options,
    required this.selectedId,
    required this.onSelected,
    required this.onClear,
  });

  final String title;
  final IconData icon;
  final List<MachineFilterOption> options;
  final int selectedId;
  final ValueChanged<MachineFilterOption> onSelected;
  final VoidCallback onClear;

  @override
  State<FilterOptionBottomSheet> createState() =>
      _FilterOptionBottomSheetState();
}

class _FilterOptionBottomSheetState extends State<FilterOptionBottomSheet> {
  final _searchController = TextEditingController();
  List<MachineFilterOption> _filtered = [];

  @override
  void initState() {
    super.initState();
    _filtered = widget.options;
    _searchController.addListener(_onSearch);
  }

  void _onSearch() {
    final query = _searchController.text.toLowerCase().trim();
    setState(() {
      _filtered = query.isEmpty
          ? widget.options
          : widget.options
              .where((o) => o.name.toLowerCase().contains(query))
              .toList();
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;
    final maxHeight = MediaQuery.of(context).size.height * 0.7;

    return Container(
      constraints: BoxConstraints(maxHeight: maxHeight),
      margin: EdgeInsets.only(bottom: bottomInset),
      decoration: BoxDecoration(
        color: context.surfaceColor,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _buildHeader(context),
          _buildSearchField(context),
          SizedBox(height: 8.h),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                '${_filtered.length} result${_filtered.length == 1 ? '' : 's'}',
                style: AppTextStyles.medium.copyWith(
                  color: context.textTertiaryColor,
                  fontSize: 12.sp,
                ),
              ),
            ),
          ),
          SizedBox(height: 4.h),
          Divider(color: context.borderColor.withValues(alpha: 0.3), height: 1),
          Flexible(child: _buildOptionsList(context)),
        ],
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Column(
      children: [
        Container(
          margin: EdgeInsets.only(top: 12.h),
          width: 40.w,
          height: 4.h,
          decoration: BoxDecoration(
            color: context.borderColor.withValues(alpha: 0.4),
            borderRadius: BorderRadius.circular(2.r),
          ),
        ),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
          child: Row(
            children: [
              Icon(widget.icon, color: AppColors.primary, size: 22.sp),
              SizedBox(width: 10.w),
              Expanded(
                child: Text(
                  widget.title,
                  style: AppTextStyles.bold.copyWith(
                    color: context.textColor,
                    fontSize: 17.sp,
                  ),
                ),
              ),
              if (widget.selectedId != 0)
                TextButton(
                  onPressed: () {
                    widget.onClear();
                    Navigator.pop(context);
                  },
                  child: Text(
                    'Clear',
                    style: AppTextStyles.semiBold.copyWith(
                      color: AppColors.error,
                      fontSize: 13.sp,
                    ),
                  ),
                ),
              GestureDetector(
                onTap: () => Navigator.pop(context),
                child: Icon(Icons.close_rounded,
                    color: context.textSecondaryColor, size: 22.sp),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildSearchField(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: TextField(
        controller: _searchController,
        autofocus: true,
        style: AppTextStyles.regular
            .copyWith(color: context.textColor, fontSize: 14.sp),
        decoration: InputDecoration(
          hintText: 'Search…',
          hintStyle: AppTextStyles.regular.copyWith(
            color: context.textTertiaryColor,
            fontSize: 14.sp,
          ),
          prefixIcon: Icon(Icons.search_rounded,
              color: context.textTertiaryColor, size: 20.sp),
          contentPadding:
              EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12.r),
            borderSide:
                BorderSide(color: context.borderColor.withValues(alpha: 0.5)),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12.r),
            borderSide:
                BorderSide(color: context.borderColor.withValues(alpha: 0.5)),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12.r),
            borderSide: const BorderSide(color: AppColors.primary),
          ),
          filled: true,
          fillColor: context.fieldBackgroundColor,
        ),
      ),
    );
  }

  Widget _buildOptionsList(BuildContext context) {
    if (_filtered.isEmpty) {
      return Padding(
        padding: EdgeInsets.all(32.r),
        child: Text(
          'No matches found',
          style: AppTextStyles.medium.copyWith(
            color: context.textSecondaryColor,
            fontSize: 14.sp,
          ),
        ),
      );
    }

    return ListView.builder(
      shrinkWrap: true,
      itemCount: _filtered.length,
      padding: EdgeInsets.symmetric(vertical: 4.h),
      itemBuilder: (context, index) {
        final option = _filtered[index];
        final isSelected = option.id == widget.selectedId;
        return InkWell(
          onTap: () {
            widget.onSelected(option);
            Navigator.pop(context);
          },
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 14.h),
            color: isSelected
                ? AppColors.primary.withValues(alpha: 0.08)
                : Colors.transparent,
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    option.name,
                    style: isSelected
                        ? AppTextStyles.semiBold.copyWith(
                            color: AppColors.primary, fontSize: 14.sp)
                        : AppTextStyles.regular.copyWith(
                            color: context.textColor, fontSize: 14.sp),
                  ),
                ),
                if (isSelected)
                  Icon(Icons.check_circle_rounded,
                      color: AppColors.primary, size: 20.sp),
              ],
            ),
          ),
        );
      },
    );
  }
}
