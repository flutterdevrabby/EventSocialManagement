import 'package:collegepark50_app/gen/colors.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../constants/text_font_style.dart';

class CustomPopUpWidget extends StatefulWidget {
  final List<String> items;
  final Function(String) onSelected;
  final bool isDarkMode;

  const CustomPopUpWidget({
    super.key,
    required this.items,
    required this.onSelected,
    required this.isDarkMode,
  });

  @override
  State<CustomPopUpWidget> createState() => _CustomPopUpWidgetState();
}

class _CustomPopUpWidgetState extends State<CustomPopUpWidget> {
  String? currentValue; // No default selection

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton<String>(
      padding: EdgeInsets.zero,

      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r)),
      color:
          widget.isDarkMode
              ? AppColors.scaffoldDarkBackgroundColor
              : Colors.white,
      onSelected: (value) {
        setState(() {
          currentValue = value;
        });
        widget.onSelected(value);
      },
      itemBuilder: (BuildContext context) {
        return widget.items.map((text) {
          return PopupMenuItem<String>(
            value: text,
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 4.h),
              child: Text(
                text,
                style: TextFontStyle.textStyle14c000000Poppins500.copyWith(
                  color: widget.isDarkMode ? Colors.white : Color(0xFF212B36),
                ),
              ),
            ),
          );
        }).toList();
      },
      icon: Icon(
        Icons.more_vert,
        color: widget.isDarkMode ? Colors.white : Colors.black,
      ),
    );
  }
}
