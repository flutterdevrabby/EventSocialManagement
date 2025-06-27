import 'package:collegepark50_app/constants/text_font_style.dart';
import 'package:collegepark50_app/helpers/ui_helpers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../common_widgets/custom_gradiant_button.dart';
import '../../../common_widgets/custom_gradiant_outer_button .dart';

class VenueDescriptionTabWidget extends StatelessWidget {
  const VenueDescriptionTabWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 1.sw,
          padding: EdgeInsets.all(16.sp),
          decoration: ShapeDecoration(
            color: Colors.white,
            shape: RoundedRectangleBorder(
              side: BorderSide(width: 1, color: const Color(0xFFDFE3E8)),
              borderRadius: BorderRadius.circular(16.r),
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              //
              Text(
                'The rapidly expanding start-up scene in Bangladesh is exciting and an indication of the potential in our youth. ',
                style: TextFontStyle.textStyle13cA7A7A7Poppins400.copyWith(
                  color: const Color(0xFF4E576A),
                  fontSize: 14.sp,
                ),
              ),

              UIHelper.verticalSpace(16.h),

              Text(
                'Partnership',
                style: TextFontStyle.textStyle16c0C0C26Poppins600.copyWith(
                  color: const Color(0xFF161C24),
                  fontSize: 14.sp,
                ),
              ),
              UIHelper.verticalSpace(8.h),

              Text(
                'The rapidly expanding start-up scene in Bangladesh is exciting and an indication of the potential in our youth. ',
                style: TextFontStyle.textStyle13cA7A7A7Poppins400.copyWith(
                  color: const Color(0xFF4E576A),
                  fontSize: 14.sp,
                ),
              ),
              UIHelper.verticalSpace(16.h),
              Text(
                'Private Limited Company',
                style: TextFontStyle.textStyle16c0C0C26Poppins600.copyWith(
                  color: const Color(0xFF161C24),
                  fontSize: 14.sp,
                ),
              ),

              UIHelper.verticalSpace(8.h),

              Text(
                'This is the ultimate and most preferred legal form. Shareholders have limited liability .',
                style: TextFontStyle.textStyle13cA7A7A7Poppins400.copyWith(
                  color: const Color(0xFF4E576A),
                  fontSize: 14.sp,
                ),
              ),
            ],
          ),
        ),
        UIHelper.verticalSpace(20.h),
        CustomGradiantOuterButton(
          buttonName: 'Add to Calendar',
          onPressed: () {},
        ),
        UIHelper.verticalSpace(8.h),
        CustomGradiantButton(buttonName: 'Add to Event', onPressed: () {}),

        UIHelper.verticalSpaceSemiLarge,
      ],
    );
  }
}
