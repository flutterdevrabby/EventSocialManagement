import 'package:collegepark50_app/common_widgets/custom_appbar.dart';
import 'package:collegepark50_app/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import '../../../common_widgets/custom_drop_down_button.dart';
import '../../../common_widgets/custom_gradiant_button.dart';
import '../../../constants/text_font_style.dart';
import '../../../helpers/all_routes.dart';
import '../../../helpers/navigation_service.dart';
import '../../../helpers/ui_helpers.dart';
import '../../../provider/theme_provider.dart';

class VenueDetailsLocationScreen extends StatefulWidget {
  const VenueDetailsLocationScreen({super.key});

  @override
  State<VenueDetailsLocationScreen> createState() =>
      _VenueDetailsLocationScreenState();
}

class _VenueDetailsLocationScreenState
    extends State<VenueDetailsLocationScreen> {
  List<String> venueNameList = ["Venu1 Name 1", "Venu1 Name21", "Venu1 Name 3"];

  String? selectedvenueName;
  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeProvider>(
      builder: (context, provider, child) {
        return Scaffold(
          appBar: CustomAppBar(
            isDarkMode: provider.isDarkMode,
            automaticallyImplyLeading: true,
            centerTitle: false,
            titleText: "Venue Details",
          ),

          body: SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Venue',
                  style: TextFontStyle.textStyle14c000000Poppins500.copyWith(
                    color:
                        provider.isDarkMode ? Colors.white : Color(0xFF161C24),
                    fontWeight: FontWeight.w900,
                  ),
                ),

                UIHelper.verticalSpace(8.h),


                /* CustomDropdownWidget(
                  isDarkMode: provider.isDarkMode,
                  items: venueNameList,
                  value: selectedvenueName,
                  hintText: 'Select Venue Name',
                  onChanged: (val) {
                    setState(() {
                      selectedvenueName = val!;
                    });
                  },
                ), */

                UIHelper.verticalSpace(16.h),
                Text(
                  'Select Venue Location',
                  style: TextFontStyle.textStyle14c000000Poppins500.copyWith(
                    color:
                        provider.isDarkMode
                            ? Colors.white
                            : const Color(0xFF161C24),
                    fontWeight: FontWeight.w900,
                    fontSize: 20.sp,
                  ),
                ),

                UIHelper.verticalSpace(16.h),
                Text(
                  'Venue',
                  style: TextFontStyle.textStyle14c000000Poppins500.copyWith(
                    color:
                        provider.isDarkMode
                            ? Colors.white
                            : const Color(0xFF161C24),
                    fontWeight: FontWeight.w900,
                  ),
                ),

                UIHelper.verticalSpace(8.h),

                ClipRRect(
                  borderRadius: BorderRadius.circular(20.r),
                  child: Image.asset(
                    Assets.images.map.path,
                    width: 1.sw,
                    height: 200.h,
                  ),
                ),
                UIHelper.verticalSpace(16.h),

                CustomGradiantButton(
                  buttonName: "Save & Next",
                  onPressed: () {
                    NavigationService.navigateTo(Routes.ticketScreen);
                  },
                ),

                /*   Row(
                  spacing: 10.w,
                  children: [
                    Expanded(
                      child: CustomOutlinedButton(
                        text: "Cancel",
                        onPressed: () {},
                      ),
                    ),
                    Expanded(
                      child: CustomGradiantButton(
                        buttonName: "Save & Next",
                        onPressed: () {
                          NavigationService.navigateTo(Routes.ticketScreen);
                        },
                      ),
                    ),
                  ],
                ), */
              ],
            ),
          ),
        );
      },
    );
  }
}
