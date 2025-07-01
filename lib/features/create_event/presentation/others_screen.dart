import 'package:collegepark50_app/common_widgets/custom_appbar.dart';
import 'package:collegepark50_app/common_widgets/custom_gradiant_button.dart';
import 'package:collegepark50_app/common_widgets/custom_outline_button.dart';
import 'package:collegepark50_app/gen/assets.gen.dart';
import 'package:collegepark50_app/helpers/navigation_service.dart';
import 'package:collegepark50_app/helpers/ui_helpers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';

import '../../../common_widgets/custom_text_form_field.dart';
import '../../../constants/text_font_style.dart';
import '../../../gen/colors.gen.dart';
import '../../../provider/theme_provider.dart';

class OthersScreen extends StatefulWidget {
  const OthersScreen({super.key});

  @override
  State<OthersScreen> createState() => _OthersScreenState();
}

class _OthersScreenState extends State<OthersScreen> {
  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeProvider>(
      builder: (context, provider, child) {
        return Scaffold(
          appBar: CustomAppBar(
            isDarkMode: provider.isDarkMode,
            automaticallyImplyLeading: true,
            centerTitle: false,
            titleText: "Others",
          ),

          body: SingleChildScrollView(
            physics: BouncingScrollPhysics(),
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Event Website Link',
                  style: TextFontStyle.textStyle14c000000Poppins500.copyWith(
                    color:
                        provider.isDarkMode
                            ? Colors.white
                            : const Color(0xFF161C24),
                    fontWeight: FontWeight.w900,
                    fontSize: 20.sp,
                  ),
                ),
                Divider(color: const Color(0xFFDFE3E8), thickness: 1.w),
                Text(
                  'Website link',
                  style: TextFontStyle.textStyle14c000000Poppins500.copyWith(
                    color:
                        provider.isDarkMode
                            ? Colors.white
                            : const Color(0xFF161C24),
                    fontWeight: FontWeight.w900,
                  ),
                ),

                UIHelper.verticalSpace(8.h),
                CustomTextFormField(
                  style: TextFontStyle.textStyle11c94969Poppins400.copyWith(
                    color:
                        provider.isDarkMode
                            ? Colors.white
                            : const Color(0xFF161C24),
                    fontSize: 15.sp,
                    fontWeight: FontWeight.w500,
                  ),
                  fillColor:
                      provider.isDarkMode ? Colors.black : AppColors.cFFFFFF,
                  filled: true,
                  hintText: "Enter URL",
                  // controller: _emailControler,
                  border: OutlineInputBorder(
                    borderSide: BorderSide(
                      width: 1.5.w,
                      color: const Color(0xFFC4CDD5),
                    ),
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                ),

                UIHelper.verticalSpace(16.h),
                Text(
                  'Advance',
                  style: TextFontStyle.textStyle14c000000Poppins500.copyWith(
                    color:
                        provider.isDarkMode
                            ? Colors.white
                            : const Color(0xFF161C24),
                    fontWeight: FontWeight.w900,
                    fontSize: 20.sp,
                  ),
                ),
                UIHelper.verticalSpace(8.h),
                Divider(color: const Color(0xFFDFE3E8), thickness: 1.w),
                UIHelper.verticalSpace(8.h),
                Text(
                  'SKU',
                  style: TextFontStyle.textStyle14c000000Poppins500.copyWith(
                    color:
                        provider.isDarkMode
                            ? Colors.white
                            : const Color(0xFF161C24),
                    fontWeight: FontWeight.w900,
                  ),
                ),
                CustomTextFormField(
                  style: TextFontStyle.textStyle11c94969Poppins400.copyWith(
                    color:
                        provider.isDarkMode
                            ? Colors.white
                            : const Color(0xFF161C24),
                    fontSize: 15.sp,
                    fontWeight: FontWeight.w500,
                  ),
                  fillColor:
                      provider.isDarkMode ? Colors.black : AppColors.cFFFFFF,
                  filled: true,
                  hintText: "Enter here your SKU",
                  // controller: _emailControler,
                  border: OutlineInputBorder(
                    borderSide: BorderSide(
                      width: 1.5.w,
                      color: const Color(0xFFC4CDD5),
                    ),
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                ),
                UIHelper.verticalSpace(10.h),
                Row(
                  spacing: 10.w,
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SvgPicture.asset(Assets.icons.about),
                    Expanded(
                      child: Text(
                        "A unique identifying code for each ticket type you’re selling",

                        style: TextFontStyle.textStyle11c94969Poppins400
                            .copyWith(
                              color:
                                  provider.isDarkMode
                                      ? Colors.white
                                      : const Color(0xFF454F5B),
                              fontSize: 14.sp,
                            ),
                      ),
                    ),
                  ],
                ),

                UIHelper.verticalSpace(20.h),

                CustomGradiantButton(
                  buttonName: 'Create new Event',
                  onPressed: () {
                    showDialog(
                      context: context,
                      builder: (BuildContext context) {
                        return Dialog(
                          backgroundColor:
                              provider.isDarkMode ? Colors.black : Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16.r),
                          ),
                          child: Padding(
                            padding: EdgeInsets.all(30.sp),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  Icons.check_circle,
                                  color: Colors.green,
                                  size: 50.sp,
                                ),
                                UIHelper.verticalSpace(16.h),
                                Text(
                                  'Your event has been successfully published',
                                  style: TextFontStyle
                                      .textStyle16c212B36Poppinsw600
                                      .copyWith(
                                        color:
                                            provider.isDarkMode
                                                ? Colors.white
                                                : const Color(0xFF161C24),
                                      ),
                                  textAlign: TextAlign.center,
                                ),
                                UIHelper.verticalSpace(10.h),
                                Text(
                                  'There are currently no scheduled events. Please check back later or explore other sections in the meantime.',
                                  style: TextFontStyle
                                      .textStyle12c000000Poppins400
                                      .copyWith(
                                        color:
                                            provider.isDarkMode
                                                ? Colors.white
                                                : const Color(0xFF454F5B),
                                        fontSize: 14.sp,
                                      ),
                                  textAlign: TextAlign.center,
                                ),
                                UIHelper.verticalSpace(24.h),

                                CustomOutlinedButton(
                                  textStyle: TextFontStyle
                                      .textStyle20c212B36PoppinsW600
                                      .copyWith(
                                        color:
                                            provider.isDarkMode
                                                ? Colors.white
                                                : const Color(0xFF637381),
                                        fontSize: 16.sp,
                                      ),
                                  width: 0.50.sw,
                                  text: 'Back to Home',
                                  onPressed: () {
                                    NavigationService.goBack;
                                  },
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    );
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
