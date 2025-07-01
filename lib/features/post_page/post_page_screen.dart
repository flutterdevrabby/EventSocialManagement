import 'package:collegepark50_app/common_widgets/custom_appbar.dart';
import 'package:collegepark50_app/common_widgets/custom_gradiant_button.dart';
import 'package:collegepark50_app/common_widgets/custom_text_form_field.dart';
import 'package:collegepark50_app/constants/text_font_style.dart';
import 'package:collegepark50_app/gen/assets.gen.dart';
import 'package:collegepark50_app/helpers/ui_helpers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';

import '../../provider/theme_provider.dart';

class PostPageScreen extends StatelessWidget {
  final String name;
  final String userPhoto;

  const PostPageScreen({
    super.key,
    required this.name,
    required this.userPhoto,
  });

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeProvider>(
      builder: (context, provider, child) {
        return Scaffold(
          appBar: CustomAppBar(
            isDarkMode: provider.isDarkMode,
            centerTitle: false,
            automaticallyImplyLeading: true,
            style: TextFontStyle.textStyle20c212B36PoppinsW600.copyWith(
              color:
                  provider.isDarkMode
                      ? const Color(0xFFFFFFFF)
                      : const Color(0xFF161C24),
            ),
            titleText: 'Create Post',
          ),

          body: Container(
            margin: EdgeInsets.symmetric(horizontal: 20.w),
            width: 1.sw,
            padding: EdgeInsets.all(16.sp),
            decoration: ShapeDecoration(
              color:
                  provider.isDarkMode ? Colors.black : const Color(0xFFF1F1F1),
              shape: RoundedRectangleBorder(
                side: BorderSide(
                  width: 1.w,
                  color:
                      provider.isDarkMode
                          ? Color(0xFF474E57)
                          : const Color(0xFFDFE3E8),
                ),
                borderRadius: BorderRadius.circular(16.r),
              ),
            ),

            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  spacing: 10.w,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      spacing: 10.w,
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(99.r),
                          child: Image.asset(
                            Assets.images.avatar.path,
                            width: 38.w,
                            height: 38.h,
                            fit: BoxFit.cover,
                          ),
                        ),
                        Text(
                          name,
                          style: TextFontStyle.textStyle16c0C0C26Poppins600
                              .copyWith(
                                color:
                                    provider.isDarkMode
                                        ? Colors.white
                                        : Color(0xFF212B36),
                              ),
                        ),
                      ],
                    ),

                    // Camera and Video Icons
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      spacing: 10.w,
                      children: [
                        InkWell(
                          onTap: () {},
                          child: SvgPicture.asset(
                            Assets.icons.cameraIcon,
                            width: 20.w,
                            height: 20.h,
                          ),
                        ),
                        InkWell(
                          onTap: () {},
                          child: SvgPicture.asset(
                            Assets.icons.videoIcon,
                            width: 20.w,
                            height: 20.h,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                UIHelper.verticalSpace(12.h),
                CustomTextFormField( 
                  fillColor:
                      provider.isDarkMode
                          ? Colors.black
                          : const Color(0xFFF1F1F1),
                  filled: true,
                  style: TextFontStyle.textStyle11c94969Poppins400.copyWith(
                    color:
                        provider.isDarkMode
                            ? Colors.white
                            : const Color(0xFF161C24),
                    fontSize: 15.sp,

                    fontWeight: FontWeight.w500,
                  ),
                  hintText: "What's on your mind?",
                  // controller: ,
                  maxLines: 10,
                  border: OutlineInputBorder(borderSide: BorderSide.none),
                ),

                UIHelper.verticalSpace(16.h),

                CustomGradiantButton(
                  buttonName: "Post",
                  onPressed: () {
                    //  NavigationService.goBack;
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
