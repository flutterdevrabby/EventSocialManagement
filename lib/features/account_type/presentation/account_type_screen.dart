import 'package:collegepark50_app/common_widgets/custom_button.dart';
import 'package:collegepark50_app/helpers/all_routes.dart';
import 'package:collegepark50_app/helpers/navigation_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../common_widgets/custom_appbar.dart';
import '../../../constants/text_font_style.dart';
import '../../../gen/assets.gen.dart';
import '../../../helpers/ui_helpers.dart';
import '../widgets/account_type_tile_widget.dart';

class AccountTypeScreen extends StatefulWidget {
  const AccountTypeScreen({super.key});

  @override
  State<AccountTypeScreen> createState() => _AccountTypeScreenState();
}

class _AccountTypeScreenState extends State<AccountTypeScreen> {
  List<Map<String, dynamic>> dataList = [
    {
      'icon': Assets.icons.profile,
      'title': 'Regular User',
      'description':
          'Discover events, follow your favorite artists, and get tailored recommendations just for you.',
    },
    {
      'icon': Assets.icons.profile,
      'title': 'Dj',
      'description':
          'Show off your mixes, attract bookings, and grow a loyal fanbase.',
    },
    {
      'icon': Assets.icons.profile,
      'title': 'Promoter',
      'description':
          'Create and manage events, sell tickets, and engage with attendees',
    },
    {
      'icon': Assets.icons.profile,
      'title': 'Artist',
      'description':
          'Promote your sound, collaborate with venues, and expand your audience.',
    },
    {
      'icon': Assets.icons.profile,
      'title': 'Venue',
      'description':
          'Showcase your venue, spotlight events, and collaborate with top artists.',
    },
  ];

  int selectedIndex = -1;
  bool showError = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        automaticallyImplyLeading: true,
        actions: [],
        titleText: 'Create Your Account',
        centerTitle: false,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        physics: BouncingScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            UIHelper.verticalSpace(10.h),
            Text(
              'Choose your account type.',
              style: TextFontStyle.textStyle11c94969Poppins400.copyWith(
                color: const Color(0xFF454F5B),
                fontSize: 14.sp,
              ),
            ),
            UIHelper.verticalSpace(20.h),

            /// List
            ListView.builder(
              itemCount: dataList.length,
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              itemBuilder: (_, index) {
                var data = dataList[index];
                return Padding(
                  padding: EdgeInsets.symmetric(vertical: 10.h),
                  child: AccountTypeTileWidget(
                    description: data['description'],
                    icon: data['icon'],
                    title: data['title'],
                    isChecked: selectedIndex == index,
                    onChanged: (value) {
                      setState(() {
                        selectedIndex = value ? index : -1;
                        showError = false;
                      });
                    },
                  ),
                );
              },
            ),

            /// Error box
            if (showError)
              Padding(
                padding: EdgeInsets.only(top: 5.h, left: 8.w),
                child: Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 10.w,
                    vertical: 8.h,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFFE5E5),
                    borderRadius: BorderRadius.circular(6.r),
                    border: Border.all(color: Colors.red),
                  ),
                  child: Text(
                    'Please select an account type to continue.',
                    style: TextStyle(
                      color: Colors.red,
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),

            UIHelper.verticalSpace(20.h),

            /// Buttons
            CustomButton(
              buttonName: 'Continue',
              onPressed: () {
                if (selectedIndex == -1) {
                  setState(() {
                    showError = true;
                  });
                } else {
                  NavigationService.navigateTo(Routes.connectAppScreen);
                }
              },
            ),
            /* Row(
              children: [
                Expanded(
                  child: CustomButton(
                    buttonName: 'Skip Now',
                    onPressed: () {
                      NavigationService.navigateTo(Routes.connectAppScreen);
                    },
                    color: Colors.white,
                    side: BorderSide(color: Colors.black),
                    textStyle: TextFontStyle.textStyle16c0C0C26Poppins600
                        .copyWith(fontSize: 16.sp, color: Colors.black),
                  ),
                ),
                UIHelper.horizontalSpace(15.w),
                Expanded(
                  child: CustomButton(
                    buttonName: 'Continue',
                    onPressed: () {
                      if (selectedIndex == -1) {
                        setState(() {
                          showError = true;
                        });
                      } else {
                        NavigationService.navigateTo(Routes.connectAppScreen);
                      }
                    },
                  ),
                ),
              ],
            ), */
          ],
        ),
      ),
    );
  }
}
