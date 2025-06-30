import 'package:collegepark50_app/constants/text_font_style.dart';
import 'package:collegepark50_app/gen/assets.gen.dart';
import 'package:collegepark50_app/helpers/all_routes.dart';
import 'package:collegepark50_app/helpers/navigation_service.dart';
import 'package:collegepark50_app/helpers/ui_helpers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../common_widgets/custom_gradiant_outerbutton .dart';
import '../../../../common_widgets/custom_outline_button.dart';

class HostInformationTabWidget extends StatefulWidget {
  final String profileImage;
  final String name;
  final String lyricsName;
  final String location;
  final String toalFollower;
  final String totalFollowing;
  final bool isDarkMode;
  const HostInformationTabWidget({
    super.key,
    required this.name,
    required this.profileImage,
    required this.lyricsName,
    required this.location,
    required this.totalFollowing,
    required this.toalFollower,
    required this.isDarkMode,
  });

  @override
  State<HostInformationTabWidget> createState() =>
      _HostInformationTabWidgetState();
}

class _HostInformationTabWidgetState extends State<HostInformationTabWidget> {
  final List<String> imagePaths = List.generate(
    10,
    (_) => Assets.images.feed1.path,
  );

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Profile Photo
        Align(
          alignment: Alignment.center,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(99.r),
            child: Image.asset(
              widget.profileImage,
              width: 60.w,
              height: 60.h,
              fit: BoxFit.cover,
            ),
          ),
        ),

        UIHelper.verticalSpace(10.h),

        // Name
        Align(
          alignment: Alignment.center,
          child: Text(
            widget.name,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextFontStyle.textStyle20c212B36PoppinsW600.copyWith(
              color: widget.isDarkMode ? Colors.white : const Color(0xFF212B36),
              fontWeight: FontWeight.w700,
              fontSize: 18.sp,
            ),
          ),
        ),

        // Lyrics Name
        Align(
          alignment: Alignment.center,
          child: Text(
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            widget.lyricsName,
            style: TextFontStyle.textStyle11c94969Poppins400.copyWith(
              color: widget.isDarkMode ? Color(0xFFA7B0B9) : Color(0xFF454F5B),
              fontSize: 14.sp,
            ),
          ),
        ),
        UIHelper.verticalSpace(10.h),

        //Location
        Align(
          alignment: Alignment.center,
          child: Row(
            spacing: 10.w,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SvgPicture.asset(
                Assets.icons.location,
                width: 20.w,
                height: 20.h,
                fit: BoxFit.cover,
                colorFilter: ColorFilter.mode(
                  widget.isDarkMode ? Color(0xFFA7B0B9) : Color(0xFF212B36),
                  BlendMode.srcIn,
                ),
              ),
              Text(
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                widget.location,
                style: TextFontStyle.textStyle11c94969Poppins400.copyWith(
                  color:
                      widget.isDarkMode ? Color(0xFFA7B0B9) : Color(0xFF454F5B),
                  fontSize: 14.sp,
                ),
              ),
            ],
          ),
        ),

        // Total Follower and tolat Following
        UIHelper.verticalSpace(10.h),
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Text(
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              widget.toalFollower,
              style: TextFontStyle.textStyle22c0C0C26Poppins700.copyWith(
                color:
                    widget.isDarkMode ? Color(0xFFA7B0B9) : Color(0xFF161C24),
                fontSize: 18.sp,
              ),
            ),
            UIHelper.horizontalSpace(16.w),

            Text(
              "Followers",
              style: TextFontStyle.textStyle22c0C0C26Poppins700.copyWith(
                color:
                    widget.isDarkMode ? Color(0xFFA7B0B9) : Color(0xFF454F5B),
                fontSize: 14.sp,
                fontWeight: FontWeight.w400,
              ),
            ),

            Spacer(),

            Text(
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              widget.totalFollowing,
              style: TextFontStyle.textStyle22c0C0C26Poppins700.copyWith(
                color:
                    widget.isDarkMode ? Color(0xFFA7B0B9) : Color(0xFF161C24),
                fontSize: 18.sp,
              ),
            ),
            UIHelper.horizontalSpace(16.w),

            Text(
              "Following",
              style: TextFontStyle.textStyle22c0C0C26Poppins700.copyWith(
                color:
                    widget.isDarkMode ? Color(0xFFA7B0B9) : Color(0xFF454F5B),
                fontSize: 14.sp,
                fontWeight: FontWeight.w400,
              ),
            ),
          ],
        ),

        UIHelper.verticalSpace(30.h),
        Row(
          spacing: 10.w,
          children: [
            Expanded(
              child: CustomGradiantOuterButton(
                boxDecorateColor:
                    widget.isDarkMode ? Colors.black : Colors.white,
                buttonName: 'Follow',
                onPressed: () {},
                borderRadius: 99.r,
              ),
            ),
            Expanded(
              child:
                  widget.isDarkMode
                      ? CustomGradiantOuterButton(
                        boxDecorateColor:
                            widget.isDarkMode ? Colors.black : Colors.white,
                        buttonName: 'Contact',
                        onPressed: () {},
                        borderRadius: 99.r,
                      )
                      : CustomOutlinedButton(text: 'Contact', onPressed: () {}),
            ),
          ],
        ),

        UIHelper.verticalSpace(12.h),

        Divider(color: const Color(0xFFDFE3E8), thickness: 1.w),
        UIHelper.verticalSpace(12.h),

        // Grid Photo
        GridView.builder(
          itemCount: imagePaths.length,
          shrinkWrap: true,
          physics: NeverScrollableScrollPhysics(),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 4,
            mainAxisSpacing: 10.w,
            crossAxisSpacing: 10.h,
          ),
          itemBuilder: (_, index) {
            return GestureDetector(
              onTap: () {
                Map<String, dynamic> data = {
                  "imageList": imagePaths,
                  "initialIndex": index,
                };
                NavigationService.navigateToWithArgs(
                  Routes.fullScreenGallery,
                  data,
                );
              },
              child: ClipRRect(
                borderRadius: BorderRadius.circular(10.r),
                child: Image.asset(imagePaths[index], fit: BoxFit.cover),
              ),
            );
          },
        ),

        UIHelper.verticalSpaceSemiLarge,
      ],
    );
  }
}
