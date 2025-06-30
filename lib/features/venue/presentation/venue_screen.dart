import 'package:collegepark50_app/common_widgets/custom_appbar.dart';
import 'package:collegepark50_app/constants/text_font_style.dart';
import 'package:collegepark50_app/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:text_gradiate/text_gradiate.dart';

import '../../../provider/theme_provider.dart';
import '../widgets/venue_card_widget.dart';

class VenueScreen extends StatefulWidget {
  const VenueScreen({super.key});

  @override
  State<VenueScreen> createState() => _VenueScreenState();
}

class _VenueScreenState extends State<VenueScreen> {
  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeProvider>(
      builder: (context, provider, child) {
        return Scaffold(
          appBar: CustomAppBar(isDarkMode: provider.isDarkMode,
            automaticallyImplyLeading: true,
            centerTitle: false,
            title: TextGradiate(
              text: Text(
                'Venue',
                style: TextFontStyle.textStyle16c212B36Poppinsw600.copyWith(
                  fontSize: 22.sp,
                ),
              ),
              colors: [
                const Color(0xFF38B7FF),
                const Color(0xFFCD6AD2),
                const Color(0xFFF54550),
              ],
              gradientType: GradientType.linear,
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
              tileMode: TileMode.clamp,
            ),
          ),
        
          body: SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 24.h,
              children: [
                Text(
                  "Effortlessly discover and reserve the perfect venue for any occasion",
                  style: TextFontStyle.textStyle14c0C0C26Poppins400.copyWith(
                    color: const Color(0xFF4E576A),
                  ),
                ),
        
                ListView.builder(
                  itemCount: 10,
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  itemBuilder: (_, index) {
                    return Padding(
                      padding: EdgeInsets.symmetric(vertical: 10.h),
                      child: VenueCardWidget(
                        venueRating: "4.8",
                        image: Assets.images.feed1.path,
                        venueTitle: 'Grand Horizon Ballroom',
                        location: 'Downtown',
                        venueDescription:
                            'An elegant venue perfect for weddings, corporate events, and special occasions.',
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        );
      }
    );
  }
}
