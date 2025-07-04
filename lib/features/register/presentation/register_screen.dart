import 'package:collegepark50_app/common_widgets/custom_appbar.dart';
import 'package:collegepark50_app/common_widgets/custom_gradiant_button.dart';
import 'package:collegepark50_app/constants/text_font_style.dart';
import 'package:collegepark50_app/gen/assets.gen.dart';
import 'package:collegepark50_app/helpers/ui_helpers.dart';
import 'package:collegepark50_app/provider/theme_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import '../../../common_widgets/custom_divider_widget.dart';
import '../../../common_widgets/custom_text_form_field.dart';
import '../widgets/host_information_widget.dart';
import '../widgets/payment_voucher_alert.dart';
import '../widgets/ticket_card_widget.dart';
import '../widgets/ticket_details_widget.dart';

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

                ListView.builder(
                  itemCount: 3,
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  itemBuilder: (_, index) {
                    return TicketCardWidget();
                  },
                ),
                UIHelper.verticalSpace(16.h),

                // First Name
                Text(
                  'First Name',
                  style: TextFontStyle.textStyle14c000000Poppins500.copyWith(
                    color: const Color(0xFFFFFFFF),
                    fontWeight: FontWeight.w900,
                  ),
                ),
                UIHelper.verticalSpace(8.h),
                CustomTextFormField(
                  isDarkMode: provider.isDarkMode,
                  filled: true,
                  hintText: "First Name",
                  border: OutlineInputBorder(
                    borderSide: BorderSide(
                      width: 1.5.w,
                      color: const Color(0xFFC4CDD5),
                    ),
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                ),
                UIHelper.verticalSpace(16.h),

                //Last Name
                Text(
                  'Last Name',
                  style: TextFontStyle.textStyle14c000000Poppins500.copyWith(
                    color: const Color(0xFFFFFFFF),
                    fontWeight: FontWeight.w900,
                  ),
                ),
                UIHelper.verticalSpace(8.h),
                CustomTextFormField(
                  isDarkMode: provider.isDarkMode,
                  filled: true,
                  hintText: "Last Name",
                  border: OutlineInputBorder(
                    borderSide: BorderSide(
                      width: 1.5.w,
                      color: const Color(0xFFC4CDD5),
                    ),
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                ),
                UIHelper.verticalSpace(16.h),

                // Email
                Text(
                  'Email',
                  style: TextFontStyle.textStyle14c000000Poppins500.copyWith(
                    color: const Color(0xFFFFFFFF),
                    fontWeight: FontWeight.w900,
                  ),
                ),
                UIHelper.verticalSpace(8.h),
                CustomTextFormField(
                  isDarkMode: provider.isDarkMode,
                  filled: true,
                  hintText: "Email",
                  border: OutlineInputBorder(
                    borderSide: BorderSide(
                      width: 1.5.w,
                      color: const Color(0xFFC4CDD5),
                    ),
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                ),
                UIHelper.verticalSpace(16.h),

                // Phone Number
                Text(
                  "Phone Number",
                  style: TextFontStyle.textStyle14c000000Poppins500.copyWith(
                    color: const Color(0xFFFFFFFF),
                    fontWeight: FontWeight.w900,
                  ),
                ),
                UIHelper.verticalSpace(8.h),
                CustomTextFormField(
                  isDarkMode: provider.isDarkMode,
                  filled: true,
                  hintText: "Phone Number",
                  border: OutlineInputBorder(
                    borderSide: BorderSide(
                      width: 1.5.w,
                      color: const Color(0xFFC4CDD5),
                    ),
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                ),
                UIHelper.verticalSpace(8.h),
                Text(
                  'Ticket Details',
                  style: TextFontStyle.textStyle14c000000Poppins500.copyWith(
                    color: const Color(0xFFFFFFFF),
                    fontWeight: FontWeight.w900,
                  ),
                ),
                UIHelper.verticalSpace(8.h),
                CustomDividerWidget(isDarkMode: provider.isDarkMode),

                UIHelper.verticalSpace(16.h),

                TicketDetailsWidget(),

                UIHelper.verticalSpace(20.h),
                CustomDividerWidget(isDarkMode: provider.isDarkMode),
                UIHelper.verticalSpace(20.h),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Total Amount:",
                      style: TextFontStyle.textStyle16Poppinsw600.copyWith(
                        color: const Color(0xFFDFE3E8),
                        fontSize: 16.sp,
                      ),
                    ),
                    Text(
                      "0.00\$",
                      style: TextFontStyle.textStyle16Poppinsw600.copyWith(
                        color: const Color(0xFFDFE3E8),
                        fontSize: 16.sp,
                      ),
                    ),
                  ],
                ),

                UIHelper.verticalSpace(20.h),

                CustomGradiantButton(
                  buttonName: "Continue to Payment",
                  onPressed: () {
                    showVoucherAlertBox(
                      context: context,
                      isDarkMode: provider.isDarkMode,
                    );
                  },
                ),

                UIHelper.verticalSpaceSemiLarge,
              ],
            ),
          ),
        );
      },
    );
  }
}
