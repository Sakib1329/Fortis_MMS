import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../domain/entities/machine_entity.dart';
import '../../../../shared/theme/app_colors.dart';
import '../../../../shared/theme/app_text_styles.dart';
import '../../../../shared/theme/app_theme.dart';

class AllocationLocationSearchSheet extends StatefulWidget {
  const AllocationLocationSearchSheet({
    super.key,
    required this.locations,
    required this.selectedId,
    required this.onSelected,
  });

  final List<MachineFilterOption> locations;
  final int selectedId;
  final ValueChanged<MachineFilterOption> onSelected;

  @override
  State<AllocationLocationSearchSheet> createState() =>
      _AllocationLocationSearchSheetState();
}

class _AllocationLocationSearchSheetState
    extends State<AllocationLocationSearchSheet> {
  final _searchController = TextEditingController();
  List<MachineFilterOption> _filtered = [];

  @override
  void initState() {
    super.initState();
    _filtered = widget.locations;
    _searchController.addListener(_onSearch);
  }

  void _onSearch() {
    final query = _searchController.text.toLowerCase().trim();
    setState(() {
      if (query.isEmpty) {
        _filtered = widget.locations;
      } else {
        _filtered = widget.locations
            .where((loc) => loc.name.toLowerCase().contains(query))
            .toList();
      }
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
                Icon(Icons.location_on_rounded,
                    color: AppColors.primary, size: 22.sp),
                SizedBox(width: 10.w),
                Text(
                  'Select Location',
                  style: AppTextStyles.bold
                      .copyWith(color: context.textColor, fontSize: 17.sp),
                ),
                const Spacer(),
                GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: Icon(Icons.close_rounded,
                      color: context.textSecondaryColor, size: 22.sp),
                ),
              ],
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: TextField(
              controller: _searchController,
              autofocus: true,
              style: AppTextStyles.regular
                  .copyWith(color: context.textColor, fontSize: 14.sp),
              decoration: InputDecoration(
                hintText: 'Search locations...',
                hintStyle: AppTextStyles.regular.copyWith(
                  color: context.textTertiaryColor,
                  fontSize: 14.sp,
                ),
                prefixIcon: Icon(Icons.search_rounded,
                    color: context.textTertiaryColor, size: 20.sp),
                suffixIcon: _searchController.text.isNotEmpty
                    ? GestureDetector(
                        onTap: () => _searchController.clear(),
                        child: Icon(Icons.clear_rounded,
                            color: context.textTertiaryColor, size: 18.sp),
                      )
                    : null,
                contentPadding:
                    EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12.r),
                  borderSide: BorderSide(
                      color: context.borderColor.withValues(alpha: 0.5)),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12.r),
                  borderSide: BorderSide(
                      color: context.borderColor.withValues(alpha: 0.5)),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12.r),
                  borderSide: const BorderSide(color: AppColors.primary),
                ),
                filled: true,
                fillColor: context.fieldBackgroundColor,
              ),
            ),
          ),
          SizedBox(height: 8.h),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                '${_filtered.length} location${_filtered.length == 1 ? '' : 's'} found',
                style: AppTextStyles.medium.copyWith(
                  color: context.textTertiaryColor,
                  fontSize: 12.sp,
                ),
              ),
            ),
          ),
          SizedBox(height: 4.h),
          Divider(color: context.borderColor.withValues(alpha: 0.3), height: 1),
          Expanded(child: _buildList(context)),
        ],
      ),
    );
  }

  Widget _buildList(BuildContext context) {
    if (_filtered.isEmpty) {
      return Center(
        child: Padding(
          padding: EdgeInsets.all(32.r),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.search_off_rounded,
                  color: context.textTertiaryColor, size: 48.sp),
              SizedBox(height: 12.h),
              Text(
                'No locations match your search',
                style: AppTextStyles.medium.copyWith(
                  color: context.textSecondaryColor,
                  fontSize: 14.sp,
                ),
              ),
            ],
          ),
        ),
      );
    }

    return ListView.builder(
      itemCount: _filtered.length,
      padding: EdgeInsets.symmetric(vertical: 4.h),
      itemBuilder: (context, index) {
        final loc = _filtered[index];
        final isSelected = loc.id == widget.selectedId;
        return InkWell(
          onTap: () {
            widget.onSelected(loc);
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
                    loc.name,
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
