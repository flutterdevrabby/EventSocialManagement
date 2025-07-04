import 'package:collegepark50_app/constants/text_font_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class TicketDetailsWidget extends StatelessWidget {
  const TicketDetailsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(spacing: 30.h,
    mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        //
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              "Subtotal:",
              style: TextFontStyle.textStyle12c000000Poppins400.copyWith(
                color: const Color(0xFF919EAB),
                fontSize: 14.sp,
              ),
            ),
            Text(
              "0.00\$",
              style: TextFontStyle.textStyle12c000000Poppins400.copyWith(
                color: const Color(0xFF919EAB),
                fontSize: 16.sp,
              ),
            ),
          ],
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              "Site Fees:",
              style: TextFontStyle.textStyle12c000000Poppins400.copyWith(
                color: const Color(0xFF919EAB),
                fontSize: 14.sp,
              ),
            ),
            Text(
              "0.00\$",
              style: TextFontStyle.textStyle12c000000Poppins400.copyWith(
                color: const Color(0xFF919EAB),
                fontSize: 16.sp,
              ),
            ),
          ],
        ),
        
      ],
    );
  }
}
