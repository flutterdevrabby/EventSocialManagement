import 'package:collegepark50_app/constants/app_constants.dart';
import 'package:collegepark50_app/helpers/di.dart';
import 'package:collegepark50_app/helpers/loading_helper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import '../../../../../common_widgets/custom_appbar.dart';
import '../../../common_widgets/custom_gradiant_button.dart';
import '../../../constants/text_font_style.dart';
import '../../../gen/assets.gen.dart';
import '../../../helpers/all_routes.dart';
import '../../../helpers/navigation_service.dart';
import '../../../helpers/ui_helpers.dart';
import '../../../networks/api_acess.dart';
import '../../../provider/account_type_provider.dart';
import '../../../provider/theme_provider.dart';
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
      'role': 'user',
    },
    {
      'icon': Assets.icons.profile,
      'title': 'Dj',
      'description':
          'Show off your mixes, attract bookings, and grow a loyal fanbase.',
      'role': 'dj',
    },
    {
      'icon': Assets.icons.profile,
      'title': 'Promoter',
      'description':
          'Create and manage events, sell tickets, and engage with attendees',
      'role': 'promoter',
    },
    {
      'icon': Assets.icons.profile,
      'title': 'Artist',
      'description':
          'Promote your sound, collaborate with venues, and expand your audience.',
      'role': 'artist',
    },
    {
      'icon': Assets.icons.profile,
      'title': 'Venue',
      'description':
          'Showcase your venue, spotlight events, and collaborate with top artists.',
      'role': 'venue',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeProvider>(
      builder: (context, provider, child) {
        bool isDarkMode = provider.isDarkMode;
        return Scaffold(
          appBar: CustomAppBar(
            isDarkMode: provider.isDarkMode,
            actions: [],
            titleText: 'Create Your Account',
            centerTitle: false,
          ),
          body: SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            physics: BouncingScrollPhysics(),
            child: Consumer<AccountTypeProvider>(
              builder: (context, provider, child) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    UIHelper.verticalSpace(10.h),
                    Text(
                      'Choose your account type.',
                      style: TextFontStyle.textStyle11c94969Poppins400.copyWith(
                        color:
                            isDarkMode ? Colors.white : const Color(0xFF454F5B),
                        fontSize: 14.sp,
                      ),
                    ),
                    UIHelper.verticalSpace(20.h),

                    /// List
                    ListView.builder(
                      padding: EdgeInsets.zero,
                      itemCount: dataList.length,
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      itemBuilder: (_, index) {
                        final data = dataList[index];
                        return Padding(
                          padding: EdgeInsets.symmetric(vertical: 10.h),
                          child: AccountTypeTileWidget(
                            isDarkMode: isDarkMode,
                            description: data['description'],
                            icon: data['icon'],
                            title: data['title'],
                            isChecked: provider.selectedIndex == index,
                            onChanged: (value) {
                              if (value) {
                                provider.selectIndex(index);
                              } else {
                                provider.reset();
                              }
                            },
                          ),
                        );
                      },
                    ),

                    /// Error box
                    if (provider.showError)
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
                    CustomGradiantButton(
                      buttonName: 'Continue',
                      onPressed: () {
                        if (provider.selectedIndex == -1) {
                          provider.showErrorMessage();
                        } else {
                          appData.write(
                            kKeyRole,
                            dataList[provider.selectedIndex]['role'],
                          );
                          accountTypeRxObj
                              .accountTypeRx(role: appData.read(kKeyRole))
                              .waitingForFuture()
                              .then((success) {
                                if (success) {
                                  NavigationService.navigateTo(
                                    Routes.connectAppScreen,
                                  );
                                }
                              });
                        }
                      },
                    ),
                    UIHelper.verticalSpaceLarge,
                  ],
                );
              },
            ),
          ),
        );
      },
    );
  }
}
