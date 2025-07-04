import 'package:collegepark50_app/common_widgets/gradiant_text_widget.dart';
import 'package:collegepark50_app/constants/text_font_style.dart';
import 'package:collegepark50_app/gen/assets.gen.dart';
import 'package:collegepark50_app/helpers/ui_helpers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class TicketCardWidget extends StatelessWidget {
  const TicketCardWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: EdgeInsets.only(bottom: 12.h),
      padding: const EdgeInsets.all(16),
      clipBehavior: Clip.antiAlias,
      decoration: ShapeDecoration(
        gradient: LinearGradient(
          begin: Alignment(1.00, 1.00),
          end: Alignment(0.05, -1.64),
          colors: [
            const Color(0xFFF54550).withAlpha(12),
            const Color(0xFFCD6AD2).withAlpha(12),
            const Color(0xFF38B7FF).withAlpha(12),
          ],
        ),
        shape: RoundedRectangleBorder(
          side: BorderSide(width: 1, color: const Color(0xFF474E57)),
          borderRadius: BorderRadius.circular(16),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            'Regular Ticket',
            style: TextFontStyle.textStyle16c212B36Poppinsw600.copyWith(
              color: const Color(0xFFDFE3E8),
              fontSize: 18.sp,
            ),
          ),

          UIHelper.verticalSpace(8.h),

          Text(
            'General Entry Pass',
            style: TextFontStyle.textStyle11c94969Poppins400.copyWith(
              color: const Color(0xFFDFE3E8),
              fontSize: 14.sp,
            ),
          ),

          UIHelper.verticalSpace(16.h),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              GradiantTextWidget(text: "Ticket Price: 150\$"),

              //
              Row(
                spacing: 8.w,
                mainAxisAlignment: MainAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  InkWell(
                    onTap: (){
                      
                    },
                    child: SvgPicture.asset(
                      Assets.icons.minus,
                      width: 24.w,
                      height: 24.h,
                      fit: BoxFit.none,
                    ),
                  ),

                  Text(
                    "0",
                    style: TextFontStyle.textStyle14c000000Poppins500.copyWith(
                      color: const Color(0xFFDFE3E8),
                      fontSize: 16.sp,
                    ),
                  ),

                  InkWell(
                    onTap: (){},
                    child: SvgPicture.asset(
                      Assets.icons.plus,
                      width: 24.w,
                      height: 24.h,
                      fit: BoxFit.none,
                    ),
                  ),
                ],
              ),
            ],
          ),

        
        ],
      ),
    );
  }
}
