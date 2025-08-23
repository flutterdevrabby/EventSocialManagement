import 'package:collegepark50_app/common_widgets/custom_appbar.dart';
import 'package:collegepark50_app/common_widgets/gradiant_text_widget.dart';
import 'package:collegepark50_app/common_widgets/waiting_widget.dart';
import 'package:collegepark50_app/constants/text_font_style.dart';
import 'package:collegepark50_app/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import '../../../helpers/ui_helpers.dart';
import '../../../networks/api_acess.dart';
import '../../../provider/theme_provider.dart';
import '../data/model/venue_response_model.dart';
import '../widgets/venue_card_widget.dart';

class VenueScreen extends StatefulWidget {
  const VenueScreen({super.key});

  @override
  State<VenueScreen> createState() => _VenueScreenState();
}

class _VenueScreenState extends State<VenueScreen> {
  @override
  void initState() {
    super.initState();

    venueRxObj.venueRx();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeProvider>(
      builder: (context, provider, child) {
        return Scaffold(
          appBar: CustomAppBar(
            isDarkMode: provider.isDarkMode,
            automaticallyImplyLeading: true,
            centerTitle: false,
            title: GradiantTextWidget(
              text: 'Venue',
              style: TextFontStyle.textStyle16c212B36Poppinsw600.copyWith(
                fontSize: 22.sp,
              ),
            ),
          ),

          body: SingleChildScrollView(
            physics: BouncingScrollPhysics(),
            padding: EdgeInsets.symmetric(horizontal: 10.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 24.h,
              children: [
                Text(
                  "Effortlessly discover and reserve the perfect venue for any occasion",
                  style: TextFontStyle.textStyle14c0C0C26Poppins400.copyWith(
                    color:
                        provider.isDarkMode
                            ? Colors.white
                            : const Color(0xFF4E576A),
                  ),
                ),

                StreamBuilder<VenueResponseModel>(
                  stream: venueRxObj.venueRxStream,
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return SizedBox(height: 0.3.sh, child: WaitingWidget());
                    } else if (!snapshot.hasData ||
                        snapshot.data!.data!.venues!.isEmpty) {
                      return SizedBox(
                        height: 0.3.sh,
                        child: Center(
                          child: Text(
                            "You haven't no Venue",
                            style: TextFontStyle.textStyle16c212B36Poppinsw600
                                .copyWith(
                                  color:
                                      provider.isDarkMode
                                          ? Color(0xFFA7B0B9)
                                          : Color(0xFF919EAB),
                                  fontSize: 14.sp,
                                  fontWeight: FontWeight.w400,
                                ),
                          ),
                        ),
                      );
                    } else if (snapshot.hasData) {
                      VenueResponseModel? venueModel = snapshot.data;
                      return ListView.builder(
                        itemCount: venueModel?.data?.venues?.length,
                        shrinkWrap: true,
                        padding: EdgeInsets.zero,
                        physics: NeverScrollableScrollPhysics(),
                        itemBuilder: (_, index) {
        
                          var data = venueModel?.data?.venues?[index];
                          return VenueCardWidget(
                            isDarkMode: provider.isDarkMode,
                            venueRating: data?.averageRating ?? 0.0,
                            image: Assets.images.feed1.path,
                            venueTitle: data?.title ?? "",
                            location: data?.location ?? "",
                            venueDescription: data?.detail?.description ?? "",

                            data: data,
                          );
                        },
                      );
                    } else {
                      return SizedBox.shrink();
                    }
                  },
                ),

                UIHelper.verticalSpaceMediumLarge,
              ],
            ),
          ),
        );
      },
    );
  }
}
