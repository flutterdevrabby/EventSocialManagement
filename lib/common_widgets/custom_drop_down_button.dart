import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants/text_font_style.dart';

class CustomDropdownWidget extends StatelessWidget {
  final List<String> items;
  final String? value;
  final Function(String?) onChanged;
  final String hintText;

  const CustomDropdownWidget({
    super.key,
    required this.items,
    required this.value,
    required this.onChanged,
    required this.hintText,
  });

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<String>(
      isDense: true,
      value: value,
      onChanged: onChanged,
      borderRadius: BorderRadius.circular(20.r),
      icon: const Icon(
        Icons.keyboard_arrow_down_rounded,
        color: Colors.deepPurple,
      ),

      style: TextFontStyle.textStyle14c000000Poppins500.copyWith(
        color: const Color(0xFF161C24),
        fontWeight: FontWeight.w900,
      ),
      decoration: InputDecoration(
        hintText: hintText,
        hintStyle: TextFontStyle.textStyle14c0C0C26Poppins400.copyWith(
          color: const Color(0xFF919EAB),
        ),
        contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
        filled: true,
        border: OutlineInputBorder(
          borderSide: BorderSide(width: 1.w, color: const Color(0xFFC4CDD5)),
          borderRadius: BorderRadius.circular(8.r),
        ),
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(width: 1.w, color: const Color(0xFFC4CDD5)),
          borderRadius: BorderRadius.circular(8.r),
        ),
        fillColor: Colors.white,
      ),

      dropdownColor: Colors.white,
      items:
          items.map((item) {
            return DropdownMenuItem<String>(value: item, child: Text(item));
          }).toList(),
    );
  }
}
