import 'package:collegepark50_app/common_widgets/custom_image_widget.dart';
import 'package:collegepark50_app/common_widgets/custom_text_form_field.dart';
import 'package:collegepark50_app/constants/text_font_style.dart';
import 'package:collegepark50_app/gen/assets.gen.dart';
import 'package:collegepark50_app/helpers/all_routes.dart';
import 'package:collegepark50_app/helpers/navigation_service.dart';
import 'package:collegepark50_app/helpers/ui_helpers.dart';
import 'package:collegepark50_app/provider/theme_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final TextEditingController _seachController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: SafeArea(
          child: Consumer<ThemeProvider>(
            builder: (context, provider, child) {
              return Column(
                children: [
                  // Image with active icon
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      CustomImageWidget(
                        width: 38.w,
                        height: 38.h,
                        image: Assets.images.avatar.path,
                      ),

                      // Edit Icon
                      InkWell(
                        onTap: () {},
                        child: Container(
                          padding: EdgeInsets.all(6.sp),
                          decoration: ShapeDecoration(
                            color:
                                provider.isDarkMode
                                    ? const Color(0xFF212B36)
                                    : const Color(0xFFF4F6F8),
                            shape: RoundedRectangleBorder(
                              side: BorderSide(
                                width: 1.w, 
                                color:
                                    provider.isDarkMode
                                        ? Colors.transparent
                                        : const Color(0xFF212B36),
                              ),
                              borderRadius: BorderRadius.circular(99.r),
                            ),
                          ),
                          child: SvgPicture.asset(
                            Assets.icons.editIcon,
                            width: 20.w,
                            height: 20.w,
                            fit: BoxFit.cover,
                            colorFilter: ColorFilter.mode(
                              provider.isDarkMode
                                  ? const Color(0xFFC4CDD5)
                                  : const Color(0xFF637381),
                              BlendMode.srcIn,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),

                  UIHelper.verticalSpace(10.h),
                  // Search Field
                  CustomTextFormField(
                    style: TextFontStyle.textStyle11c94969Poppins400.copyWith(
                      color:
                          provider.isDarkMode
                              ? Colors.white
                              : Color(0xFF161C24),
                      fontSize: 15.sp,
                      fontWeight: FontWeight.w500,
                    ),
                    controller: _seachController,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(99.r),
                      borderSide: BorderSide(color: Colors.grey),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(99.r),
                      borderSide: BorderSide(color: Colors.grey),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(99.r),
                      borderSide: BorderSide(color: Colors.blue),
                    ),
                    errorBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(99.r),
                      borderSide: BorderSide(color: Colors.red),
                    ),
                    hintText: "Share your Experience",
                    keyboardType: TextInputType.text,
                    prefixIcon: Assets.icons.search,
                  ),

                  UIHelper.verticalSpace(16.h),

                  ListView.builder(
                    itemCount: 10,
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    itemBuilder: (_, index) {
                      return InkWell(
                        onTap: () {
                          NavigationService.navigateTo(Routes.inboxScreen);
                        },
                        child: Container(
                          padding: EdgeInsets.symmetric(
                            vertical: 10.h,
                            horizontal: 10.w,
                          ),
                          child: Row(
                            spacing: 10.w,
                            children: [
                              Stack(
                                children: [
                                  CustomImageWidget(
                                    image: Assets.images.avatar.path,
                                    width: 48.w,
                                    height: 48.h,
                                  ),

                                  Positioned(
                                    bottom: 2.h,
                                    right: 2.w,
                                    child: SvgPicture.asset(
                                      Assets.icons.activeIcon,
                                      width: 10.w,
                                      height: 10.h,
                                    ),
                                  ),
                                ],
                              ),

                              Expanded(
                                child: Column(
                                  spacing: 5.h,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(
                                          "Xian Zhou",
                                          style: TextFontStyle
                                              .textStyle16c0C0C26Poppins600
                                              .copyWith(
                                                color:
                                                    provider.isDarkMode
                                                        ? const Color(
                                                          0xFFDFE3E8,
                                                        )
                                                        : const Color(
                                                          0xFF212B36,
                                                        ),
                                                fontSize: 14.sp,
                                              ),
                                        ),
                                        Text(
                                          "3 days",
                                          style: TextFontStyle
                                              .textStyle12c000000Poppins400
                                              .copyWith(
                                                color:
                                                    provider.isDarkMode
                                                        ? const Color(
                                                          0xFFA7B0B9,
                                                        )
                                                        : const Color(
                                                          0xFF919EAB,
                                                        ),
                                              ),
                                        ),
                                      ],
                                    ),

                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Expanded(
                                          child: Text(
                                            "How to Boost...",
                                            overflow: TextOverflow.ellipsis,
                                            style: TextFontStyle
                                                .textStyle14c0C0C26Poppins400
                                                .copyWith(
                                                  color:
                                                      provider.isDarkMode
                                                          ? const Color(
                                                            0xFFA7B0B9,
                                                          )
                                                          : const Color(
                                                            0xFF212B36,
                                                          ),
                                                ),
                                          ),
                                        ),

                                        SvgPicture.asset(
                                          Assets.icons.unseenIcon,
                                          width: 10.w,
                                          height: 10.h,
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
