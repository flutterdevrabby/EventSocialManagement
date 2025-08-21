import 'package:avatar_stack/animated_avatar_stack.dart';
import 'package:collegepark50_app/common_widgets/custom_cached_network_image.dart';
import 'package:collegepark50_app/common_widgets/custom_gradiant_button.dart';
import 'package:collegepark50_app/gen/assets.gen.dart';
import 'package:collegepark50_app/helpers/ui_helpers.dart';
import 'package:collegepark50_app/provider/theme_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';

import '../../../../constants/text_font_style.dart';
import '../../../../helpers/all_routes.dart';
import '../../../../helpers/navigation_service.dart';
import '../../../common_widgets/custom_gradiant_outerbutton .dart';
import '../../../gen/colors.gen.dart';

class UpCommingEventWidget extends StatelessWidget {
  final String image;
  final String musicTitle;
  final String location;
  final String dateTime;

  // Event Details
  final String bannerUrl;
  final List<String> tags;
  final int likeCount;
  final int commentCount;
  final int shareCount;

  // User Details
  final String avatar;
  final String name;
  final String createdAt;
  final String title;
  final String description;

  // Venue Details
  final String startDate;
  final String startTime;
  final String endDate;
  final String endTime;
  final String phoneNumber;

  const UpCommingEventWidget({
    super.key,
    required this.image,
    required this.musicTitle,
    required this.location,
    required this.dateTime,

    // Event Details
    required this.bannerUrl,
    required this.tags,
    required this.likeCount,
    required this.commentCount,

    // User Details
    required this.shareCount,
    required this.avatar,
    required this.name,
    required this.createdAt,
    required this.title,
    required this.description,

    // Venue Details
    required this.startDate,
    required this.startTime,
    required this.endDate,
    required this.endTime,
    required this.phoneNumber,
  });

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeProvider>(
      builder: (context, provider, child) {
        return Container(
          width: double.infinity,
          padding: EdgeInsets.all(20.sp),

          decoration: ShapeDecoration(
            color:
                provider.isDarkMode
                    ? AppColors.scaffoldDarkBackgroundColor
                    : Colors.white,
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
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Image
              ClipRRect(
                borderRadius: BorderRadius.circular(8.r),
                child: CustomCachedNetworkImage(
                  imageUrl: image,
                  fit: BoxFit.cover,
                  width: 1.sw,
                  height: 160.h,
                ),
              ),

              UIHelper.verticalSpace(16.h),

              Text(
                musicTitle,
                style: TextFontStyle.textStyle16c212B36Poppinsw600.copyWith(
                  color: provider.isDarkMode ? Colors.white : AppColors.c212B36,
                ),
              ),

              UIHelper.verticalSpace(16.h),

              _buildContent(
                icon: Assets.icons.location,
                text: location,
                isFontSize: false,
                isDarkMode: provider.isDarkMode,
              ),

              UIHelper.verticalSpace(10.h),

              _buildContent(
                icon: Assets.icons.timer,
                text: dateTime,
                isFontSize: true,
                isDarkMode: provider.isDarkMode,
              ),
              UIHelper.verticalSpace(10.h),

              // Profile Views
              AnimatedAvatarStack(
                height: 28.h,
                avatars: [
                  for (var n = 0; n < 3; n++)
                    NetworkImage('https://i.pravatar.cc/150?img=$n'),
                ],
              ),

              UIHelper.verticalSpace(16.h),
              Row(
                spacing: 10.w,
                children: [
                  Expanded(
                    child: CustomGradiantOuterButton(
                      boxDecorateColor:
                          provider.isDarkMode ? Colors.black : Colors.white,
                      buttonName: 'Event Details',
                      onPressed: () {
                        Map<String, dynamic> data = {
                          "eventTitle": "Event Details",

                          "image": bannerUrl,
                          "tagList": tags,
                          "totalLikes": likeCount,
                          "totalComments": commentCount,
                          "totalShare": shareCount,
                          "profileImage": avatar,
                          "userName": name,
                          "time": createdAt,
                          "musicTitle": title,
                          "musicDescription": description,
                          "dateTime": dateTime,
                          "location": location,
                          "organizerLogo": bannerUrl,
                          "organizerName": name,
                          "contactNumber": phoneNumber,
                        };
                        NavigationService.navigateToWithArgs(
                          Routes.eventDetailsScreen,
                          data,
                        );
                      },
                    ),
                  ),

                  Expanded(
                    child: CustomGradiantButton(
                      buttonName: 'Register Now',
                      onPressed: () {
                        NavigationService.navigateTo(Routes.registerScreen);
                      },
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}

Widget _buildContent({
  required String icon,
  required String text,
  required bool isFontSize,
  required bool isDarkMode,
}) {
  return Row(
    spacing: 8.w,
    crossAxisAlignment: CrossAxisAlignment.start,
    mainAxisAlignment: MainAxisAlignment.start,
    mainAxisSize: MainAxisSize.min,
    children: [
      SvgPicture.asset(
        icon,
        width: 20.w,
        height: 20.h,
        fit: BoxFit.none,
        colorFilter: ColorFilter.mode(
          isDarkMode ? Color(0xFFA7B0B9) : Color(0xFF919EAB),
          BlendMode.srcIn,
        ),
      ),

      Expanded(
        child: Text(
          text,
          overflow: TextOverflow.ellipsis,
          maxLines: 2,
          style:
              isFontSize
                  ? TextFontStyle.textStyle13SFProText400.copyWith(
                    color: isDarkMode ? Color(0xFFA7B0B9) : Color(0xFF919EAB),
                    fontSize: 12.sp,
                  )
                  : TextFontStyle.textStyle13SFProText400.copyWith(
                    color: isDarkMode ? Color(0xFFA7B0B9) : Color(0xFF919EAB),
                    fontSize: 14.sp,
                  ),
        ),
      ),
    ],
  );
}
