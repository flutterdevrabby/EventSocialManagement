import 'package:collegepark50_app/gen/assets.gen.dart';
import 'package:collegepark50_app/helpers/ui_helpers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:text_gradiate/text_gradiate.dart';

import 'features/chat/presentation/chat_screen.dart';
import 'features/event/presentation/event_screen.dart';
import 'features/home/presentation/home_screen.dart';
import 'features/post_page/post_page_screen.dart';
import 'features/profile/presentation/profile_screen.dart';
import 'gen/colors.gen.dart';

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
    return Scaffold(
      body: _screenList[_index],
      bottomNavigationBar: ClipRRect(
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(30),
          topRight: Radius.circular(30),
        ),
        child: Container(
          decoration: const BoxDecoration(
            color: Colors.white,
            boxShadow: [
              BoxShadow(
                color: Color(0x66434547),
                blurRadius: 101.80,
                offset: Offset(0, -13),
                spreadRadius: 0,
              ),
            ],
          ),
          child: BottomNavigationBar(
            currentIndex: _index,
            onTap: (value) {
              setState(() {
                _index = value;
              });
            },
            type: BottomNavigationBarType.fixed,
            backgroundColor: Colors.white,
            elevation: 0,
            items: List.generate(5, (i) {
              return _buildBottomNavigationBarItem(
                icon:
                    [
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
      width: isCreate ? 45.w : 30.w,
      height: isCreate ? 45.h : 30.h,
      colorFilter:
          isCreate
              ? null
              : isSelected
              ? null
              : const ColorFilter.mode(Colors.grey, BlendMode.srcIn),
    );

    if (isCreate) {
      return BottomNavigationBarItem(
        label: '',
        icon: Container(
          margin: EdgeInsets.only(top: 5.h),
          padding: EdgeInsets.all(6.w),
          decoration: const BoxDecoration(
            shape: BoxShape.circle,
            color: Colors.white,
          ),
          child: iconWidget,
        ),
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
                      Rect.fromLTWH(0, 0, bounds.width, bounds.height),
                    ),
                child: iconWidget,
              )
              : iconWidget,
          UIHelper.verticalSpace(5.h),
          isSelected
              ? TextGradiate(
                text: Text(label, style: TextStyle(fontSize: 10.sp)),
                colors: [
                  AppColors.c38B7FF,
                  AppColors.cCD6AD2,
                  AppColors.cF54650,
                ],
                gradientType: GradientType.linear,
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
              )
              : Text(
                label,
                style: TextStyle(fontSize: 10.sp, color: Colors.grey),
              ),
        ],
      ),
    );
  }
}
