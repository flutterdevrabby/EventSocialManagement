import 'package:collegepark50_app/common_widgets/custom_appbar.dart';
import 'package:collegepark50_app/constants/text_font_style.dart';
import 'package:collegepark50_app/gen/assets.gen.dart';
import 'package:collegepark50_app/helpers/ui_helpers.dart';
import 'package:collegepark50_app/provider/theme_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import '../../../common_widgets/custom_divider_widget.dart';
import '../widgets/host_information_widget.dart';
import '../widgets/ticket_card_widget.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeProvider>(
      builder: (context, provider, child) {
        return Scaffold(
          appBar: CustomAppBar(
            isDarkMode: provider.isDarkMode,
            automaticallyImplyLeading: true,
            titleText: "Register Now",
            centerTitle: false,
          ),

          body: SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            physics: BouncingScrollPhysics(),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Host Information
                HostInformationWidget(
                  image: Assets.images.onboard1.path,
                  musicTitle: 'Music Festival on Ground',
                  location: 'New School Tishman Auditorium',
                  dateTime: 'Jan 6 2025 8:00pm',
                  hostName: 'Host: DJ Baharul',
                ),

                // Select Tickets
                Text(
                  'Select Tickets',
                  textAlign: TextAlign.center,
                  style: TextFontStyle.textStyle20c212B36PoppinsW600.copyWith(
                    color: Colors.white,
                  ),
                ),

                UIHelper.verticalSpace(10.h),
                // Custom Divider Widget
                CustomDividerWidget(isDarkMode: provider.isDarkMode),

                UIHelper.verticalSpace(10.h),

                TicketCardWidget()
              ],
            ),
          ),
        );
      },
    );
  }
}
