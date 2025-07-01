import 'package:collegepark50_app/constants/text_font_style.dart';
import 'package:collegepark50_app/gen/assets.gen.dart';
import 'package:collegepark50_app/provider/theme_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';

import 'common_widgets/gradiant_text_widget.dart';
import 'features/chat/presentation/chat_screen.dart';
import 'features/event/presentation/event_screen.dart';
import 'features/home/presentation/home_screen.dart';
import 'features/post_page/post_page_screen.dart';
import 'features/profile/presentation/profile_screen.dart';
import 'gen/colors.gen.dart';
import 'helpers/ui_helpers.dart';

class NavigationScreen extends StatefulWidget {
  const NavigationScreen({super.key});

  @override
  State<NavigationScreen> createState() => _NavigationScreenState();
}

class _NavigationScreenState extends State<NavigationScreen> {
  final List<Widget> _screenList = [
    HomeScreen(),
    EventScreen(),
    PostPageScreen(name: 'Evaneo', userPhoto: Assets.images.avatar.path),
    ChatScreen(),
    ProfileScreen(),
  ];

  int _index = 0;

  @override
  Widget build(BuildContext context) {
    var isDarkMode = Provider.of<ThemeProvider>(context).isDarkMode;

    return Scaffold(
      body: _screenList[_index],
      bottomNavigationBar: ClipRRect(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(30.r),
          topRight: Radius.circular(30.r),
        ),
        child: Container(
          padding: EdgeInsets.symmetric(vertical: 10.h),
          decoration: BoxDecoration(
            color: isDarkMode ? Colors.black : Colors.white,
          ),
          child: BottomNavigationBar(
            currentIndex: _index,
            onTap: (value) {
              setState(() {
                _index = value;
              });
            },
            type: BottomNavigationBarType.fixed,
            backgroundColor: isDarkMode ? Colors.black : Colors.white,
            elevation: 0,
            items: List.generate(5, (i) {
              return _buildBottomNavigationBarItem(
                icon:
                    _index == i
                        ? [
                          Assets.icons.gHome,
                          Assets.icons.gEvent,
                          Assets.icons.navCreate, // center icon remains same
                          Assets.icons.gInbox,
                          Assets.icons.gProfile,
                        ][i]
                        : [
                          Assets.icons.navHome,
                          Assets.icons.navEvent,
                          Assets.icons.navCreate,
                          Assets.icons.navMessage,
                          Assets.icons.navProfile,
                        ][i],

                label: ['Home', 'Event', '', 'Inbox', 'Profile'][i],
                isSelected: _index == i,
                isCreate: i == 2,
              );
            }),
          ),
        ),
      ),
    );
  }

  BottomNavigationBarItem _buildBottomNavigationBarItem({
    required String icon,
    required String label,
    required bool isSelected,
    bool isCreate = false,
  }) {
    final iconWidget = SvgPicture.asset(
      icon,

      width: isCreate ? 40.w : 24.w,
      height: isCreate ? 40.h : 24.h,
      colorFilter:
          isCreate
              ? null
              : isSelected
              ? null
              : ColorFilter.mode(Color(0xFF919EAB), BlendMode.srcIn),
    );

    if (isCreate) {
      return BottomNavigationBarItem(
        label: '',
        icon: Container(child: iconWidget),
      );
    }

    return BottomNavigationBarItem(
      label: '',
      icon: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          isSelected
              ? ShaderMask(
                shaderCallback:
                    (bounds) => LinearGradient(
                      colors: [
                        AppColors.c38B7FF,
                        AppColors.cCD6AD2,
                        AppColors.cF54650,
                      ],
                    ).createShader(
                      Rect.fromLTWH(0.w, 0.h, bounds.width, bounds.height),
                    ),
                child: iconWidget,
              )
              : iconWidget,
          UIHelper.verticalSpace(5.h),
          isSelected
              ? GradiantTextWidget(
                text: label,
                style: TextFontStyle.textStyle11c0C0C26Poppins500.copyWith(
                  fontSize: 10.sp,
                ),
              )
              : Text(
                label,
                style: TextFontStyle.textStyle11c0C0C26Poppins500.copyWith(
                  color: const Color(0xFF919EAB),
                  fontSize: 10.sp,
                ),
              ),
        ],
      ),
    );
  }
}
