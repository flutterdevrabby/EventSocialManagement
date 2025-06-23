import 'package:collegepark50_app/common_widgets/custom_text_form_field.dart';
import 'package:collegepark50_app/gen/assets.gen.dart';
import 'package:collegepark50_app/helpers/ui_helpers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../widgets/feed_card_widget.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        physics: ClampingScrollPhysics(),
        child: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  SvgPicture.asset(
                    Assets.icons.logo,
                    width: 30.w,
                    height: 30.h,
                    fit: BoxFit.cover,
                  ),

                  Spacer(),

                  InkWell(
                    onTap: () {},
                    child: Container(
                      padding: EdgeInsets.all(6.sp),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: Color(0xFFDFE3E8),
                          width: 1.w,
                        ),
                      ),
                      child: SvgPicture.asset(
                        Assets.icons.searchIcon,
                        width: 20.w,
                        height: 20.h,
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),
                  UIHelper.horizontalSpace(10.w),
                  InkWell(
                    onTap: () {},
                    child: Container(
                      padding: EdgeInsets.all(6.sp),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: Color(0xFFDFE3E8),
                          width: 1.w,
                        ),
                      ),
                      child: SvgPicture.asset(
                        Assets.icons.notification,
                        width: 20.w,
                        height: 20.h,
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),

                  UIHelper.horizontalSpace(10.w),
                  InkWell(
                    onTap: () {},
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(99.r),
                      child: Image.asset(
                        Assets.images.avatar.path,
                        width: 40.w,
                        height: 40.h,
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),
                ],
              ),

              UIHelper.verticalSpace(20.h),

              // Post new
              Container(
                width: 1.sw,
                padding: EdgeInsets.all(16.sp),
                decoration: ShapeDecoration(
                  color: Colors.white,
                  shape: RoundedRectangleBorder(
                    side: BorderSide(
                      width: 1.w,
                      color: const Color(0x19010313),
                    ),
                    borderRadius: BorderRadius.circular(12.sp),
                  ),
                ),

                child: Row(
                  spacing: 10.w,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(99.r),
                      child: Image.asset(
                        Assets.images.avatar.path,
                        width: 40.w,
                        height: 40.h,
                        fit: BoxFit.contain,
                      ),
                    ),

                    Expanded(
                      child: CustomTextFormField(
                        hintText: "What’s on your mind?",
                        readOnly: true,
                        filled: true,
                        fillColor: Color(0xFFF1F1F1),
                      ),
                    ),
                  ],
                ),
              ),

              UIHelper.verticalSpace(20.h),

              /*   ListView.builder(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemBuilder: (_, index) {
                  return Container(
                    decoration: ShapeDecoration(
                      color: Colors.white,
                      shape: RoundedRectangleBorder(
                        side: BorderSide(
                          width: 1,
                          color: const Color(0xFFF54550),
                        ),
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(8),
                          topRight: Radius.circular(8),
                        ),
                      ),
                      shadows: [
                        BoxShadow(
                          color: Color(0x0F339999),
                          blurRadius: 2,
                          offset: Offset(0, 1),
                          spreadRadius: 0,
                        ),
                        BoxShadow(
                          color: Color(0x19339999),
                          blurRadius: 3,
                          offset: Offset(0, 1),
                          spreadRadius: 0,
                        ),
                      ],
                    ),
                  );
                },
              ), */
              ListView.builder(
                itemCount: 10,
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemBuilder: (_, index) {
                  return Padding(
                    padding: EdgeInsets.symmetric(vertical: 10.h),
                    child: FeedCardWidget(
                      userPhoto: Assets.images.avatar.path,
                      userName: 'Dj Smith',
                      time: '12 min ago',
                      caption:
                          "This was one of the most epic journeys I've ever taken to attend a program",
                      tagList: [
                        '#enjoymoment',
                        ' #party',
                        ' #moment',
                        '#nightout',
                        '#enjoymoment',
                        ' #party',
                        ' #moment',
                        '#nightout',
                      ],
                      imageList: [
                        Assets.images.feed1.path,
                        Assets.images.feed2.path,
                        Assets.images.feed2.path,
                        Assets.images.feed1.path,
                      ],
                      totalLike: '899',
                      totalComments: '25',
                      totalShare: '26',
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
