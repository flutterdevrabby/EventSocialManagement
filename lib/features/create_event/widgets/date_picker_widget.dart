import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../common_widgets/custom_text_form_field.dart';
import '../../../constants/text_font_style.dart';

class DatePickerWidget extends StatelessWidget {
  final bool isDarkMode;
  final GestureTapCallback onTap;
  final TextEditingController dateControler;
  final String title;
  final String? Function(String?)? validator;
  const DatePickerWidget({
    super.key,
    required this.isDarkMode,
    required this.onTap,
    required this.dateControler,
    required this.title,
    required this.validator,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 5.h,
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          title,
          style: TextFontStyle.textStyle14c000000Poppins500.copyWith(
            color: isDarkMode ? Colors.white : const Color(0xFF161C24),
            fontWeight: FontWeight.w900,
          ),
        ),
        CustomTextFormField(
          readOnly: true,
          isDarkMode: isDarkMode,
          filled: true,
          validator: validator,
          hintText: "DD - MM - YYYY",
          suffixIcon: InkWell(
            onTap: onTap,
            child: Icon(
              Icons.calendar_month,
              color: isDarkMode ? Colors.white : Colors.black,
            ),
          ),
          controller: dateControler,
          border: OutlineInputBorder(
            borderSide: BorderSide(
              width: 1.5.w,
              color: const Color(0xFFC4CDD5),
            ),
            borderRadius: BorderRadius.circular(8.r),
          ),
        ),
      ],
    );
  }
}
