import 'package:collegepark50_app/constants/text_font_style.dart';
import 'package:collegepark50_app/helpers/ui_helpers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

import '../../../common_widgets/custom_gradiant_button.dart';
import '../../../common_widgets/custom_gradiant_outerbutton .dart';
import '../../../common_widgets/custom_text_form_field.dart';
import '../../../gen/assets.gen.dart';
import '../../../gen/colors.gen.dart';

class VenueFeedbackTabWidget extends StatefulWidget {
  const VenueFeedbackTabWidget({super.key});

  @override
  State<VenueFeedbackTabWidget> createState() => _VenueFeedbackTabWidgetState();
}

class _VenueFeedbackTabWidgetState extends State<VenueFeedbackTabWidget> {
  double userRating = 0;

  final TextEditingController _userRatingController = TextEditingController();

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
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Your Review Rating:",
                style: TextFontStyle.textStyle16c212B36Poppinsw600.copyWith(
                  color: const Color(0xFF1B1F3B),
                  fontSize: 14.sp,
                  fontWeight: FontWeight.bold,
                ),
              ),

              RatingBar.builder(
                itemSize: 20.sp,
                initialRating: 0,
                minRating: 1,
                direction: Axis.horizontal,
                allowHalfRating: true,
                itemCount: 5,
                itemBuilder:
                    (context, _) => const Icon(Icons.star, color: Colors.amber),
                onRatingUpdate: (rating) {
                  setState(() {
                    userRating = rating;
                  });
                },
              ),
            ],
          ),

          UIHelper.verticalSpace(12.h),

          Divider(color: const Color(0xFFDFE3E8), thickness: 1.w),

          Text(
            "Review",
            style: TextFontStyle.textStyle16c212B36Poppinsw600.copyWith(
              color: const Color(0xFF1B1F3B),
              fontSize: 14.sp,
              fontWeight: FontWeight.bold,
            ),
          ),

          UIHelper.verticalSpace(12.h),

          Divider(color: const Color(0xFFDFE3E8), thickness: 1.w),

          CustomTextFormField(
            isDarkMode: true,
            fillColor: AppColors.cFFFFFF,
            filled: true,
            maxLines: 3,  
            hintText: "Enter Review Here",
            controller: _userRatingController,
            border: OutlineInputBorder(
              borderSide: BorderSide(
                width: 1.5.w,
                color: const Color(0xFFC4CDD5),
              ),
              borderRadius: BorderRadius.circular(8.r),
            ),
          ),

          UIHelper.verticalSpace(12.h),

          Divider(color: const Color(0xFFDFE3E8), thickness: 1.w),
          UIHelper.verticalSpace(12.h),

          Row(
            spacing: 10.w,
            children: [
              Expanded(
                child: CustomGradiantOuterButton(
                  buttonName: 'Cancel',
                  onPressed: () {},
                ),
              ),
              UIHelper.verticalSpace(8.h),
              Expanded(
                child: CustomGradiantButton(
                  buttonName: 'Post Feedback',
                  onPressed: () {},
                ),
              ),
            ],
          ),
          UIHelper.verticalSpace(24.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Guest Reviews",
                style: TextFontStyle.textStyle16c212B36Poppinsw600.copyWith(
                  color: const Color(0xFF1B1F3B),
                  fontSize: 14.sp,
                  fontWeight: FontWeight.bold,
                ),
              ),

              Row(
                spacing: 5.w,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  SvgPicture.asset(
                    Assets.icons.starIcon,
                    width: 20.w,
                    height: 20.h,
                  ),
                  Text(
                    "4.8",
                    style: TextFontStyle.textStyle16c212B36Poppinsw600.copyWith(
                      color: const Color(0xFF1B1F3B),
                      fontSize: 14.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  Text(
                    "(240 reviews)",
                    style: TextFontStyle.textStyle16c212B36Poppinsw600.copyWith(
                      color: const Color(0xFF637381),
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ],
              ),
            ],
          ),
          UIHelper.verticalSpace(12.h),

          Divider(color: const Color(0xFFDFE3E8), thickness: 1.w),

          ListView.builder(
            itemCount: 10,
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            itemBuilder: (_, index) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    spacing: 10.w,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Text(
                        "Jessica Williams",
                        style: TextFontStyle.textStyle16c212B36Poppinsw600
                            .copyWith(
                              color: const Color(0xFF1B1F3B),
                              fontSize: 14.sp,
                              fontWeight: FontWeight.bold,
                            ),
                      ),

                      RatingBarIndicator(
                        rating: 3.5,
                        itemBuilder:
                            (context, index) =>
                                const Icon(Icons.star, color: Colors.amber),
                        itemCount: 5,
                        itemSize: 20.sp,
                        direction: Axis.horizontal,
                      ),
                    ],
                  ),

                  UIHelper.verticalSpace(5.h),

                  Text(
                    "14 Nov 2025",
                    style: TextFontStyle.textStyle16c212B36Poppinsw600.copyWith(
                      color: const Color(0xFF637381),
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  UIHelper.verticalSpace(8.h),
                  Text(
                    "Beautiful venue with great amenities. The only reason I'm not giving 5 stars is because parking got a bit crowded with our large event",
                    style: TextFontStyle.textStyle16c212B36Poppinsw600.copyWith(
                      color: const Color(0xFF637381),
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  UIHelper.verticalSpace(12.h),

                  Divider(color: const Color(0xFFDFE3E8), thickness: 1.w),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}
