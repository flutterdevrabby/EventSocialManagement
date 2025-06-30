import 'package:collegepark50_app/common_widgets/custom_appbar.dart';
import 'package:collegepark50_app/common_widgets/gradiant_text_widget.dart';
import 'package:collegepark50_app/constants/text_font_style.dart';
import 'package:collegepark50_app/features/venue_details/widgets/venue_feedback_tab_widget.dart';
import 'package:collegepark50_app/gen/assets.gen.dart';
import 'package:collegepark50_app/helpers/ui_helpers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:text_gradiate/text_gradiate.dart';

import '../../../provider/theme_provider.dart';
import '../widgets/venue_all_details_widget.dart';
import '../widgets/venue_card_information_widget.dart';
import '../widgets/venue_description_tab_widget.dart';
import '../widgets/venue_highlight_tab_widget.dart';
import '../widgets/venue_location_tab_widget.dart';

class VenueDetailsScreen extends StatefulWidget {
  final String image;
  final String venueTitle;
  final String location;
  final String venueDescription;
  final String venueRating;
  const VenueDetailsScreen({
    super.key,
    required this.image,
    required this.venueTitle,
    required this.location,
    required this.venueDescription,
    required this.venueRating,
  });

  @override
  State<VenueDetailsScreen> createState() => _VenueDetailsScreenState();
}

class _VenueDetailsScreenState extends State<VenueDetailsScreen> {
  final List<String> _tabList = [
    "Venue Descriptions",
    "Venue Highlights",
    "Location",
    "Feedback",
  ];

  int selectedTabIndex = 0;
  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeProvider>(
      builder: (context, provider, child) {
        return Scaffold(
          appBar: CustomAppBar(
            automaticallyImplyLeading: true,
            centerTitle: false,
            title: GradiantTextWidget(
              text: 'Venue Details',
              style: TextFontStyle.textStyle16c212B36Poppinsw600.copyWith(
                fontSize: 22.sp,
              ),
            ),

            isDarkMode: provider.isDarkMode,
          ),

          body: SingleChildScrollView(
            physics: BouncingScrollPhysics(),
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                VenueAllDetailWidget(
                  venueRating: widget.venueRating,
                  image: widget.image,
                  venueTitle: widget.venueTitle,
                  location: widget.location,
                  venueDescription: widget.venueDescription,
                ),

                //  Venue Card Information Widget
                VenueCardInformationWidget(
                  organizerName: 'organizerName',
                  organizerLogo: Assets.icons.activeIcon,
                  dateTime: 'dateTime',
                  location: 'location',
                ),

                UIHelper.verticalSpace(24.h),
                // Custom Tabbar
                SizedBox(
                  height: 40.h,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: _tabList.length,
                    itemBuilder: (context, index) {
                      final bool isSelected = selectedTabIndex == index;
                      return Padding(
                        padding: EdgeInsets.symmetric(horizontal: 8.w),
                        child: InkWell(
                          onTap: () {
                            setState(() {
                              selectedTabIndex = index;
                            });
                          },
                          child:
                              isSelected
                                  ? TextGradiate(
                                    text: Text(
                                      _tabList[index],
                                      style: TextFontStyle
                                          .textStyle16c212B36Poppinsw600
                                          .copyWith(
                                            color: const Color(0xFFF54550),
                                            fontSize: 14.sp,
                                          ),
                                    ),
                                    colors: const [
                                      Color(0xFF38B7FF),
                                      Color(0xFFCD6AD2),
                                      Color(0xFFF54550),
                                    ],
                                    gradientType: GradientType.linear,
                                    begin: Alignment.centerLeft,
                                    end: Alignment.centerRight,
                                    tileMode: TileMode.clamp,
                                  )
                                  : Text(
                                    _tabList[index],
                                    style: TextFontStyle
                                        .textStyle16c212B36Poppinsw600
                                        .copyWith(
                                          color: const Color(0xFF454F5B),
                                          fontSize: 14.sp,
                                        ),
                                  ),
                        ),
                      );
                    },
                  ),
                ),

                if (selectedTabIndex == 0) VenueDescriptionTabWidget(),
                if (selectedTabIndex == 1) VenueHighlightTabWidget(),
                if (selectedTabIndex == 2) VenueLocationTabWidget(),
                if (selectedTabIndex == 3) VenueFeedbackTabWidget(),
              ],
            ),
          ),
        );
      },
    );
  }
}
