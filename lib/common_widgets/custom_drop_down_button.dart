import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';

import '../constants/text_font_style.dart';

class CustomDropDownButtonWidget extends StatelessWidget {
  final List<String> items;
  final String hintText;
  final bool isDarkMode;
  final bool isExpanded;
  final Function(String?) onChanged;
  final String? selectedValue;
  const CustomDropDownButtonWidget({
    super.key,
    required this.items,
    required this.hintText,
    required this.isDarkMode,
    required this.onChanged,
    required this.selectedValue,
    this.isExpanded = false,
  });

  @override
  Widget build(BuildContext context) {
    return DropdownButton2(
      isExpanded: isExpanded,
      style: TextFontStyle.textStyle14c000000Poppins500.copyWith(
        color: isDarkMode ? Colors.white : const Color(0xFF161C24),
        fontWeight: FontWeight.w900,
      ),
      value: selectedValue,
      onChanged: onChanged,
      hint: Text(
        hintText,
        overflow: TextOverflow.ellipsis,
        maxLines: 1,
        style: TextFontStyle.textStyle14c0C0C26Poppins400.copyWith(
          color: isDarkMode ? Colors.white : const Color(0xFF919EAB),
        ),
      ),

      items:
          items
              .map(
                (item) =>
                    DropdownMenuItem<String>(
                      value: item, child: Text(
                        item
                        
                        
                        
                        )),
              )
              .toList(),
    );
  }
}

/* import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants/text_font_style.dart';

class CustomDropdownWidget extends StatelessWidget {
  final List<String> items;
  final String? value;
  final Function(String?) onChanged;
  final String hintText;
  final bool isDarkMode;

  const CustomDropdownWidget({
    super.key,
    required this.items,
    required this.value,
    required this.onChanged,
    required this.hintText,
    required this.isDarkMode,
  });

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<String>(
      isExpanded: false,
      isDense: true,
      value: value,
      onChanged: onChanged,
      borderRadius: BorderRadius.circular(20.r),
      icon: Icon(
        Icons.keyboard_arrow_down_rounded,
        color: isDarkMode ? Colors.white : Colors.black,
      ),
      hint: Text(
        hintText,
        overflow: TextOverflow.ellipsis,
        maxLines: 1,
        style: TextFontStyle.textStyle14c0C0C26Poppins400.copyWith(

          color: isDarkMode ? Colors.white : const Color(0xFF919EAB),
        ),
      ),
      style: TextFontStyle.textStyle14c000000Poppins500.copyWith(
        color: isDarkMode ? Colors.white : const Color(0xFF161C24),
        fontWeight: FontWeight.w900,
      ),
      decoration: InputDecoration(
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
        fillColor: isDarkMode ? Colors.black : Colors.white,
      ),
      dropdownColor: isDarkMode ? Colors.black : Colors.white,
      items:
          items.map((item) {
            return DropdownMenuItem<String>(value: item, child: Text(item));
          }).toList(),
    );
  }
}
 */
