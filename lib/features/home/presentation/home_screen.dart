import 'package:collegepark50_app/common_widgets/custom_text_form_field.dart';
import 'package:collegepark50_app/gen/assets.gen.dart';
import 'package:collegepark50_app/helpers/ui_helpers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../constants/text_font_style.dart';
import '../../../gen/colors.gen.dart';
import '../../auth/presentation/sign_up/sign_up_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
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

                // TabBar : Tabs
                Container(
                  // Unselected Background Color
                  decoration: BoxDecoration(
                    color: AppColors.c333334,
                    borderRadius: BorderRadius.circular(7.r),
                  ),
                  child: TabBar(
                    padding: EdgeInsets.zero,
                    labelPadding: EdgeInsets.zero,

                    // Text Color
                    labelColor: AppColors.cFFFFFF,
                    unselectedLabelColor: AppColors.cFFFFFF,

                    // Text styles
                    labelStyle: TextFontStyle.textStyle10c101820NunitoSansW400,
                    unselectedLabelStyle: TextFontStyle.textStyle13SFProText400,

                    // Tab indicator
                    indicator: BoxDecoration(
                      color: AppColors.c060644,
                      borderRadius: BorderRadius.circular(7.r),
                    ),
                    tabs: const [Tab(text: "Register"), Tab(text: "Login")],
                  ),
                ),

                TabBarView(children: [SignupScreen(), SignupScreen()]),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
