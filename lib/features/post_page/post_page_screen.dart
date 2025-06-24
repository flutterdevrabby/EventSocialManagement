import 'package:collegepark50_app/common_widgets/custom_appbar.dart';
import 'package:collegepark50_app/constants/text_font_style.dart';
import 'package:collegepark50_app/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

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
    return Scaffold(
      appBar: CustomAppBar(
        centerTitle: false,
        automaticallyImplyLeading: true,
        style: TextFontStyle.textStyle20c212B36PoppinsW600.copyWith(
          color: const Color(0xFF161C24),
        ),
        titleText: 'Create Post',
      ),

      body: Container(
        width: 1.sw,
        padding: EdgeInsets.all(16.sp),
        decoration: ShapeDecoration(
          color: Colors.white,
          shape: RoundedRectangleBorder(
            side: BorderSide(width: 1.w, color: const Color(0xFFDFE3E8)),
            borderRadius: BorderRadius.circular(16.r),
          ),
        ),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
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
                  userPhoto,
                  style: TextFontStyle.textStyle16c0C0C26Poppins600.copyWith(
                    color: const Color(0xFF212B36),
                  ),
                ),
              ],
            ),

            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              spacing: 10.w,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(99.r),
                  child: Image.asset(
                    userPhoto,
                    width: 38.w,
                    height: 38.h,
                    fit: BoxFit.cover,
                  ),
                ),
                Text(
                  name,
                  style: TextFontStyle.textStyle16c0C0C26Poppins600.copyWith(
                    color: const Color(0xFF212B36),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
