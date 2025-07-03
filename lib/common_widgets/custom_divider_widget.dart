import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomDividerWidget extends StatelessWidget {

  final bool isDarkMode;
  const CustomDividerWidget({super.key, required this.isDarkMode});

  @override
  Widget build(BuildContext context) {
    return Divider(
      
      color: isDarkMode ? Color(0xFF474E57) :  Color(0xFFDFE3E8), thickness: 1.w);
  }
}
