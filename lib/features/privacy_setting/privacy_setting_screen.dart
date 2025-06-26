import 'package:collegepark50_app/common_widgets/custom_appbar.dart';
import 'package:collegepark50_app/constants/text_font_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PrivacySettingScreen extends StatefulWidget {
  const PrivacySettingScreen({super.key});

  @override
  State<PrivacySettingScreen> createState() => _PrivacySettingScreenState();
}

class _PrivacySettingScreenState extends State<PrivacySettingScreen> {
  bool isOn = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        automaticallyImplyLeading: true,
        centerTitle: false,
        titleText: "Privacy Setting",
      ),

      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Custom Notification Setup',
                  style: TextFontStyle.textStyle14c000000Poppins500.copyWith(
                    color: const Color(0xFF161C24),
                    fontSize: 16.sp,fontWeight: FontWeight.w900,
                  ),
                ),

                GestureDetector(
                  onTap: () => setState(() => isOn = !isOn),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    width: 50.w,
                    height: 30.h,
                    padding: EdgeInsets.all(4.sp),
                    decoration: BoxDecoration(
                      color: Colors.transparent,
                      borderRadius: BorderRadius.circular(20.r),
                      border: Border.all(
                        color: Colors.grey.shade400,
                        width: 2.w,
                      ),
                    ),
                    child: AnimatedAlign(
                      duration: const Duration(milliseconds: 300),
                      alignment:
                          isOn ? Alignment.centerRight : Alignment.centerLeft,
                      child: Container(
                        width: 22.w,
                        height: 22.h,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: LinearGradient(
                            colors: [Colors.blue, Colors.purple, Colors.pink],
                            begin: Alignment.centerLeft,
                            end: Alignment.centerRight,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
