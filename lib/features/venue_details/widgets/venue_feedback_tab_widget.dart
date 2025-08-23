import 'package:collegepark50_app/constants/text_font_style.dart';
import 'package:collegepark50_app/helpers/loading_helper.dart';
import 'package:collegepark50_app/helpers/toast.dart';
import 'package:collegepark50_app/helpers/ui_helpers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:intl/intl.dart';

import '../../../common_widgets/custom_gradiant_button.dart';
import '../../../common_widgets/custom_gradiant_outerbutton .dart';
import '../../../common_widgets/custom_text_form_field.dart';
import '../../../gen/assets.gen.dart';
import '../../../gen/colors.gen.dart';
import '../../../networks/api_acess.dart';
import '../../venue/data/model/venue_response_model.dart';

class VenueFeedbackTabWidget extends StatefulWidget {
  final Venue? data;
  final bool isDarkMode;
  const VenueFeedbackTabWidget({
    super.key,
    required this.data,
    required this.isDarkMode,
  });

  @override
  State<VenueFeedbackTabWidget> createState() => _VenueFeedbackTabWidgetState();
}

class _VenueFeedbackTabWidgetState extends State<VenueFeedbackTabWidget> {
  double userRating = 0;

  final TextEditingController _userRatingController = TextEditingController();

  @override
  void dispose() {
    _userRatingController.dispose();
    super.dispose();
  }

  final _formKey = GlobalKey<FormState>();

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
      child: Form(
        key: _formKey,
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

                // user Rationg
                RatingBar.builder(
                  itemSize: 20.sp,
                  initialRating: userRating,
                  minRating: 1,
                  direction: Axis.horizontal,
                  allowHalfRating: true,
                  itemCount: 5,
                  itemBuilder:
                      (context, _) =>
                          const Icon(Icons.star, color: Colors.amber),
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

            // User Rating
            CustomTextFormField(
              style: TextFontStyle.textStyle11c94969Poppins400.copyWith(
                color: widget.isDarkMode ? Colors.white : Colors.black,
                fontSize: 15.sp,
                fontWeight: FontWeight.w500,
              ),
              keyboardType: TextInputType.text,
              textInputAction: TextInputAction.done,

              isDarkMode: true,
              fillColor: AppColors.cFFFFFF,
              filled: true,
              maxLines: 3,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return "Review is required";
                }
                return null;
              },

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
                    onPressed: () {
                      setState(() {
                        userRating = 0.0;
                        _userRatingController.clear();
                        _formKey.currentState?.reset();
                      });
                    },
                  ),
                ),
                UIHelper.verticalSpace(8.h),
                Expanded(
                  child: CustomGradiantButton(
                    buttonName: 'Post Feedback',
                    onPressed: () {
                      // Rating check
                      if (userRating == 0.0) {
                        ToastUtil.showShortToast(
                          title: "Warning",
                          message: "Please give a Rating",
                        );
                        return; // Stop execution if no rating
                      }

                      // Form validation
                      if (_formKey.currentState!.validate()) {
                        venueRatingRxObj
                            .venueRatingRx(
                              comment: _userRatingController.text.toString(),
                              rating: userRating.toString(),
                              id: widget.data!.id!,
                            )
                            .waitingForFuture()
                            .then((success) async{
                            await venueRxObj.venueRx();
                              ToastUtil.showShortToast(
                                title: "Success",
                                message: "Review submitted successfully",
                              );

                              // Reset after success
                              _userRatingController.clear();
                              userRating = 0.0;

                            });
                      }
                    },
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
                      (widget.data?.averageRating ?? 0.0).toString(),
                      style: TextFontStyle.textStyle16c212B36Poppinsw600
                          .copyWith(
                            color: const Color(0xFF1B1F3B),
                            fontSize: 14.sp,
                            fontWeight: FontWeight.bold,
                          ),
                    ),

                    Text(
                      "(${widget.data?.reviewsCount} reviews)",
                      style: TextFontStyle.textStyle16c212B36Poppinsw600
                          .copyWith(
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
              itemCount: widget.data?.reviews?.length,
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              itemBuilder: (_, index) {
                var data = widget.data?.reviews?[index];
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      spacing: 10.w,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Text(
                          data?.user?.name ?? '',
                          style: TextFontStyle.textStyle16c212B36Poppinsw600
                              .copyWith(
                                color: const Color(0xFF1B1F3B),
                                fontSize: 14.sp,
                                fontWeight: FontWeight.bold,
                              ),
                        ),

                        RatingBarIndicator(
                          rating: double.tryParse(data?.rating ?? "") ?? 0.0,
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
                      DateFormat(
                        'dd MMM yyyy, hh:mm a',
                      ).format(data!.createdAt!),
                      style: TextFontStyle.textStyle16c212B36Poppinsw600
                          .copyWith(
                            color: const Color(0xFF637381),
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w400,
                          ),
                    ),
                    UIHelper.verticalSpace(8.h),
                    Text(
                      data.comment ?? "",
                      style: TextFontStyle.textStyle16c212B36Poppinsw600
                          .copyWith(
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
      ),
    );
  }
}
