import 'package:collegepark50_app/constants/text_font_style.dart';
import 'package:collegepark50_app/helpers/ui_helpers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

import '../../../gen/assets.gen.dart';

class VenueHighlightTabWidget extends StatelessWidget {
  const VenueHighlightTabWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 1.sw,

      padding: EdgeInsets.all(16.sp),
      decoration: ShapeDecoration(
        color: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16.r),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Signature Features",
            style: TextFontStyle.textStyle16c212B36Poppinsw600.copyWith(
              color: const Color(0xFF1B1F3B),
              fontSize: 14.sp,
              fontWeight: FontWeight.bold,
            ),
          ),

          UIHelper.verticalSpace(12.h),

          Divider(color: const Color(0xFFDFE3E8), thickness: 1.w),

          UIHelper.verticalSpace(12.h),

          ListView.builder(
            itemCount: 10,
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            itemBuilder: (_, index) {
              return Padding(
                padding: EdgeInsets.symmetric(vertical: 10.h, horizontal: 20.w),
                child: Row(
                  spacing: 10.w,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    SvgPicture.asset(
                      Assets.icons.checkbox,
                      width: 20.w,
                      height: 20.h,
                    ),

                    Expanded(
                      child: Text(
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        "State-of-the-art sound system",
                        style: TextFontStyle.textStyle12c000000Poppins400
                            .copyWith(
                              color: const Color(0xFF454F5B),
                              fontSize: 14.sp,
                            ),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
