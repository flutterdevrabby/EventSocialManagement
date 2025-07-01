import 'package:collegepark50_app/constants/text_font_style.dart';
import 'package:collegepark50_app/features/profile/widgets/edit_profile_button_widget.dart';
import 'package:collegepark50_app/gen/assets.gen.dart';
import 'package:collegepark50_app/helpers/all_routes.dart';
import 'package:collegepark50_app/helpers/navigation_service.dart';
import 'package:collegepark50_app/helpers/ui_helpers.dart';
import 'package:collegepark50_app/provider/theme_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';

import '../../../common_widgets/custom_image_widget.dart';
import '../../../gen/colors.gen.dart';

class ProfileCardWidget extends StatelessWidget {
  final String profileAvatar;
  final String name;
  final String email;
  final String location;

  const ProfileCardWidget({
    super.key,
    required this.profileAvatar,
    required this.name,
    required this.email,
    required this.location,
  });

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeProvider>(
      builder: (context, provider, child) {
        return Container(
          width: double.infinity,
          padding: EdgeInsets.all(24.sp),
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
              Align(
                alignment: Alignment.center,
                child: CustomImageWidget(
                  image: profileAvatar, //Assets.images.avatar.path
                ),
              ),

              UIHelper.verticalSpace(16.h),

              // Name
              Center(
                child: Text(
                  name,
                  style: TextFontStyle.textStyle22c0C0C26Poppins700.copyWith(
                    color:
                        provider.isDarkMode ? Colors.white : Color(0xFF212B36),
                    fontSize: 20.sp,
                  ),
                ),
              ),
              UIHelper.verticalSpace(10.h),
              _buildProfileWidget(
                icon: Assets.icons.email,
                title: email,
                isDarkMode: provider.isDarkMode,
              ),
              UIHelper.verticalSpace(10.h),
              _buildProfileWidget(
                icon: Assets.icons.location,
                title: location,
                isDarkMode: provider.isDarkMode,
              ),
              UIHelper.verticalSpace(10.h),
              Divider(color: const Color(0xFFDFE3E8), thickness: 1.w),

              UIHelper.verticalSpace(10.h),

              // Edit Profile Button
              EditProfileButtonWidget(
                icon: Assets.icons.edit,
                text: 'Edit Info',
                onTap: () {
                  NavigationService.navigateTo(Routes.manageAccountScreen);
                },
              ),
            ],
          ),
        );
      },
    );
  }
}

Widget _buildProfileWidget({
  required String icon,
  required String title,
  required bool isDarkMode,
}) {
  return Row(
    spacing: 10.w,

    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      SvgPicture.asset(
        icon,
        width: 20.w,
        height: 20.h,
        colorFilter: ColorFilter.mode(
          isDarkMode ? Color(0xFFA7B0B9) : Color(0xFF919EAB),
          BlendMode.srcIn,
        ),
      ),
      Text(
        title,
        style: TextFontStyle.textStyle11c94969Poppins400.copyWith(
          color: isDarkMode ? Color(0xFFA7B0B9) : const Color(0xFF919EAB),
          fontSize: 14.sp,
          fontWeight: FontWeight.w400,
        ),
      ),
    ],
  );
}
