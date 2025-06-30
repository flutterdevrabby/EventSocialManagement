import 'package:collegepark50_app/common_widgets/custom_appbar.dart';
import 'package:collegepark50_app/constants/text_font_style.dart';
import 'package:collegepark50_app/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';

import '../../provider/theme_provider.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeProvider>(
      builder: (context, provider, child) {
        return Scaffold(
          appBar: CustomAppBar(isDarkMode: provider.isDarkMode,
            automaticallyImplyLeading: true,
            titleText: "Notifications",
            centerTitle: false,
          ),
        
          body: SingleChildScrollView(
            physics: BouncingScrollPhysics(),
            padding: EdgeInsets.symmetric(horizontal: 20.w),
        
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(20.r),
                  topRight: Radius.circular(20.r),
                ),
              ),
              padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Notifications",
                    style: TextFontStyle.textStyle16c0C0C26Poppins600.copyWith(
                      color: const Color(0xFF212B36),
                    ),
                  ),
                  Text(
                    "You have 4 unread  message",
                    style: TextFontStyle.textStyle11c94969Poppins400.copyWith(
                      color: const Color(0xFF637381),
                      fontSize: 14.sp,
                    ),
                  ),
                  ListView.builder(
                    itemCount: 10,
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    itemBuilder: (_, index) {
                      return ListTile(
                        title: Text(
                          'You have new message',
                          style: TextFontStyle.textStyle16c0C0C26Poppins600,
                        ),
        
                        subtitle: Text(
                          '07 Sep 2020',
                          style: TextStyle(
                            color: const Color(0xFF919EAB),
                            fontSize: 12,
                            fontFamily: 'Poppins',
                            fontWeight: FontWeight.w400,
                            height: 1.50,
                          ),
                        ),
                        leading: SvgPicture.asset(
                          Assets.icons.chat,
                          width: 20.w,
                          height: 20.h,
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
    );
  }
}
