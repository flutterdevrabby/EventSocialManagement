/* import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';


import '../constants/text_font_style.dart';
import '../gen/colors.gen.dart';

class CustomDropdown extends StatelessWidget {
  final List<String> items;
  final String? selectedItem;
  final Function(String?) onChanged;
  final EdgeInsetsGeometry? padding;
  final Decoration? decoration;
  final TextStyle? style;

  const CustomDropdown({
    super.key,
    required this.items,
    required this.selectedItem,
    required this.onChanged,
    this.padding,
    this.decoration,
    this.style,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: padding ?? EdgeInsets.symmetric(horizontal: 15.w, vertical: 5.h),
      decoration:
          decoration ??
          BoxDecoration(
            border: Border.all(color: AppColors.c8F9098, width: 1.w),
            borderRadius: BorderRadius.circular(15.r),
          ),
      child: DropdownButton<String>(
        borderRadius: BorderRadius.circular(15.r),
        isExpanded: true,
        underline: SizedBox(),
        value: selectedItem ?? items.first,
        items:
            items
                .map(
                  (item) => DropdownMenuItem(
                    value: item,
                    child: Text(
                      item,
                      style:
                          style ??
                          TextFontStyle
                              .textStyle15cB4B6B4NunitoSansSemiBoldw700,
                    ),
                  ),
                )
                .toList(),
        onChanged: onChanged,
      ),
    );
  }
}
 */