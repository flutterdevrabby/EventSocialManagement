import 'package:collegepark50_app/constants/text_font_style.dart';
import 'package:collegepark50_app/helpers/ui_helpers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../common_widgets/custom_gradiant_button.dart';
import '../../../common_widgets/custom_gradiant_outerbutton .dart';
import '../../venue/data/model/venue_response_model.dart';

class VenueDescriptionTabWidget extends StatelessWidget {
  // Venue Response Model
  final Venue? data;
  const VenueDescriptionTabWidget({super.key, required this.data});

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
                data?.detail?.description ?? "",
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
