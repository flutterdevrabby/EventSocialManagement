import 'package:collegepark50_app/common_widgets/custom_gradiant_button.dart';
import 'package:collegepark50_app/gen/assets.gen.dart';
import 'package:collegepark50_app/helpers/all_routes.dart';
import 'package:collegepark50_app/helpers/navigation_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import '../../../../../../common_widgets/custom_appbar.dart';
import '../../../../constants/text_font_style.dart';
import '../../../../helpers/ui_helpers.dart';
import '../../../provider/theme_provider.dart';
import '../widgets/connect_app_title_widget.dart';

class ConnectAppScreen extends StatefulWidget {
  const ConnectAppScreen({super.key});

  @override
  State<ConnectAppScreen> createState() => _ConnectAppScreenState();
}

class _ConnectAppScreenState extends State<ConnectAppScreen> {
  int selectedIndex = -1;
  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeProvider>(
      builder: (context, provider, child) {
        return Scaffold(
          appBar: CustomAppBar(
            isDarkMode: provider.isDarkMode,
            automaticallyImplyLeading: true,
            actions: [],
            titleText: 'Connect to App',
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
                  'Connect your favorite services to enhance your event experience. These integrations will provide personalized event recommendations and simplify sharing.',
                  style: TextFontStyle.textStyle11c94969Poppins400.copyWith(
                    color:
                        provider.isDarkMode
                            ? Colors.white
                            : const Color(0xFF454F5B),
                    fontSize: 14.sp,
                  ),
                ),
                UIHelper.verticalSpace(20.h),

                ListView.builder(
                  itemCount: 5,
                  padding: EdgeInsets.zero,
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  itemBuilder: (_, index) {
                    return ConnectAppTitleWidget(
                      isDarkMode: provider.isDarkMode,
                      isChecked: selectedIndex == index,
                      title: 'Instagram',
                      subtitle:
                          'Connect to discover events and purchase tickets directly within the app.',
                      icon: Assets.icons.instragram,
                      onTap: () {
                        setState(() {
                          selectedIndex = index;
                        });
                      },
                    );
                  },
                ),
                UIHelper.verticalSpace(20.h),

                CustomGradiantButton(
                  buttonName: 'Continue',
                  onPressed: () {
                    NavigationService.navigateToReplacement(
                      Routes.navigationScreen,
                    );
                  },
                ),

                UIHelper.verticalSpaceMedium,
              ],
            ),
          ),
        );
      },
    );
  }
}
