import 'package:collegepark50_app/common_widgets/custom_appbar.dart';
import 'package:collegepark50_app/common_widgets/custom_text_form_field.dart';
import 'package:collegepark50_app/constants/text_font_style.dart';
import 'package:collegepark50_app/gen/assets.gen.dart';
import 'package:collegepark50_app/provider/theme_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';

import '../../../common_widgets/custom_image_widget.dart';
import '../widgets/receiver_widget.dart';
import '../widgets/sender_widget.dart';

class InboxScreen extends StatefulWidget {
  const InboxScreen({super.key});

  @override
  State<InboxScreen> createState() => _InboxScreenState();
}

class _InboxScreenState extends State<InboxScreen> {
  String selectedValue = 'Unfriend'; // Selected option

  final TextEditingController _inputController = TextEditingController();

  @override
  void dispose() {
    _inputController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeProvider>(
      builder: (context, provider, child) {
        return Scaffold(
          resizeToAvoidBottomInset: true,
          appBar: CustomAppBar(
            isDarkMode: provider.isDarkMode,
            title: Row(
              spacing: 10.w,
              children: [
                Stack(
                  children: [
                    CustomImageWidget(
                      image: Assets.images.avatar.path,
                      width: 30.w,
                      height: 30.h,
                    ),

                    Positioned(
                      bottom: 2.h,
                      right: 2.w,
                      child: SvgPicture.asset(
                        Assets.icons.activeIcon,
                        width: 10.w,
                        height: 10.h,
                      ),
                    ),
                  ],
                ),

                //
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Lewis Simmons',
                      style: TextFontStyle.textStyle16c0C0C26Poppins600
                          .copyWith(
                            color:
                                provider.isDarkMode
                                    ? Colors.white
                                    : const Color(0xFF161C24),
                            fontSize: 14.sp,
                          ),
                    ),
                    Text(
                      'Active Now',
                      style: TextFontStyle.textStyle16c0C0C26Poppins600
                          .copyWith(
                            fontSize: 10.sp,
                            color:
                                provider.isDarkMode
                                    ? const Color(0xFF637381)
                                    : const Color(0xFF919EAB),
                          ),
                    ),
                  ],
                ),
              ],
            ),
            automaticallyImplyLeading: true,
            centerTitle: false,
            actions: [
              PopupMenuButton<String>(
                padding: EdgeInsets.zero,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12.r),
                ),
                color: Colors.white,
                onSelected: (value) {
                  setState(() {
                    selectedValue = value;
                  });
                },
                itemBuilder:
                    (BuildContext context) => [
                      _buildMenuItem('Unfriend', selectedValue == 'Unfriend'),
                      _buildMenuItem(
                        'Block User',
                        selectedValue == 'Block User',
                      ),
                      _buildMenuItem('Report', selectedValue == 'Report'),
                    ],
                icon: const Icon(Icons.more_vert),
              ),
            ],
          ),

          body: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  physics: BouncingScrollPhysics(),
                  padding: EdgeInsets.symmetric(horizontal: 20.w),
                  child: ListView.builder(
                    itemCount: 10,
                    physics: NeverScrollableScrollPhysics(),
                    shrinkWrap: true,
                    padding: EdgeInsets.zero,
                    itemBuilder: (_, index) {
                      if (index % 2 == 1) {
                        return ReceiverWidget(
                          isDarkMode: provider.isDarkMode,
                          image: Assets.images.avatar.path,
                          time: '4:02PM',
                          message:
                              'Hey John, I am looking for the best admin template. Could you please help me to find it out?',
                        );
                      } else {
                        return SenderWidget(
                          isDarkMode: provider.isDarkMode,
                          time: '4:02PM',
                          message:
                              'Stack admin is the responsive bootstrap 4 admin template.',
                        );
                      }
                    },
                  ),
                ),
              ),

              // Message Input Field
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
                child: CustomTextFormField(
                  hintText: "Type a message",
                  controller: _inputController,
                  hintStyle: TextFontStyle.textStyle11c94969Poppins400.copyWith(
                    color:
                        provider.isDarkMode
                            ? const Color(0xFF637381)
                            : const Color(0xFF161C24),
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w500,
                  ),
                  style: TextFontStyle.textStyle11c94969Poppins400.copyWith(
                    color:
                        provider.isDarkMode
                            ? Colors.white
                            : const Color(0xFF161C24),
                    fontSize: 15.sp,
                    fontWeight: FontWeight.w500,
                  ),

                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8.r),
                    borderSide: BorderSide(
                      color:
                          provider.isDarkMode
                              ? Color(0xFF454F5B)
                              : const Color(0xFFC4CDD5),
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8.r),
                    borderSide: BorderSide(
                      color:
                          provider.isDarkMode
                              ? Color(0xFF454F5B)
                              : const Color(0xFFC4CDD5),
                    ),
                  ),
                  errorBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8.r),
                    borderSide: BorderSide(color: Colors.red),
                  ),
                  border: OutlineInputBorder(
                    borderSide: BorderSide(
                      width: 1.w,
                      color:
                          provider.isDarkMode
                              ? Color(0xFF454F5B)
                              : const Color(0xFFC4CDD5),
                    ),
                    borderRadius: BorderRadius.circular(8.r),
                  ),

                  suffixIcon: Padding(
                    padding: EdgeInsets.all(8.0.sp),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        SvgPicture.asset(
                          Assets.icons.gallery,
                          width: 25.w,
                          height: 25.h,
                        ),
                        SizedBox(width: 8.w),
                        SvgPicture.asset(
                          Assets.icons.sendd,
                          width: 25.w,
                          height: 25.h,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

PopupMenuItem<String> _buildMenuItem(String text, bool isSelected) {
  return PopupMenuItem<String>(
    value: text,
    padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
    child: Container(
      decoration:
          isSelected
              ? BoxDecoration(
                color: const Color(0xFFF5F6F8),
                borderRadius: BorderRadius.circular(8.r),
              )
              : null,
      padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            text,
            style: TextFontStyle.textStyle14c000000Poppins500.copyWith(
              color: const Color(0xFF212B36),
            ),
          ),
          if (isSelected)
            Icon(Icons.check, color: Color(0xFF2DB6A3), size: 18.sp),
        ],
      ),
    ),
  );
}
