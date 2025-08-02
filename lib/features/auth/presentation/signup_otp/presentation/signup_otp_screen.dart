import 'package:collegepark50_app/gen/assets.gen.dart';
import 'package:collegepark50_app/helpers/all_routes.dart';
import 'package:collegepark50_app/helpers/loading_helper.dart';
import 'package:collegepark50_app/helpers/navigation_service.dart';
import 'package:collegepark50_app/helpers/ui_helpers.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:pinput/pinput.dart';
import 'package:provider/provider.dart';

import '../../../../../common_widgets/custom_appbar.dart';
import '../../../../../common_widgets/custom_gradiant_button.dart';
import '../../../../../constants/text_font_style.dart';
import '../../../../../networks/api_acess.dart';
import '../../../../../provider/otp_provider.dart';
import '../../../../../provider/theme_provider.dart';
import '../../../widgets/pinput_theme_widget.dart';

class SignupOtpScreen extends StatefulWidget {
  final String email;
  const SignupOtpScreen({super.key, required this.email});

  @override
  State<SignupOtpScreen> createState() => _SignupOtpScreenState();
}

class _SignupOtpScreenState extends State<SignupOtpScreen> {
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeProvider>(
      builder: (context, provider, child) {
        return Scaffold(
          appBar: CustomAppBar(
            isDarkMode: provider.isDarkMode,
            automaticallyImplyLeading: true,
            actions: [],
            titleText: 'Verification',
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
                  'We send you a verification code to ${widget.email}. Please check your Inbox.',
                  style: TextFontStyle.textStyle11c94969Poppins400.copyWith(
                    color:
                        provider.isDarkMode
                            ? Colors.white
                            : const Color(0xFF454F5B),
                    fontSize: 14.sp,
                  ),
                ),

                UIHelper.verticalSpace(20.h),

                Text(
                  'Enter your OTP code',
                  style: TextFontStyle.textStyle11c94969Poppins400.copyWith(
                    color:
                        provider.isDarkMode
                            ? Colors.white
                            : const Color(0xFF161C24),
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),

                UIHelper.verticalSpace(20.h),

                /// Pinput Form Field
                Consumer<OtpProvider>(
                  builder: (context, provider, child) {
                    return Align(
                      alignment: Alignment.center,
                      child: Form(
                        key: _formKey,
                        child: Pinput(
                          inputFormatters: [
                            FilteringTextInputFormatter.digitsOnly,
                            LengthLimitingTextInputFormatter(4),
                          ],
                          forceErrorState: provider.isOtpInvalid,
                          isCursorAnimationEnabled: true,
                          keyboardType: TextInputType.number,
                          pinAnimationType: PinAnimationType.slide,
                          cursor: Container(
                            width: 2.w,
                            height: 20.h,
                            color: Colors.red,
                          ),
                          animationCurve: Curves.fastEaseInToSlowEaseOut,
                          textInputAction: TextInputAction.done,
                          length: 4,
                          defaultPinTheme: PinputThemeWidget.defaultTheme(
                            context,
                          ),
                          focusedPinTheme: PinputThemeWidget.focusedTheme(
                            context,
                          ),
                          submittedPinTheme:
                              provider.isOtpInvalid
                                  ? PinputThemeWidget.errorTheme(context)
                                  : PinputThemeWidget.submittedTheme(context),
                          errorPinTheme: PinputThemeWidget.errorTheme(context),
                          pinputAutovalidateMode:
                              PinputAutovalidateMode.onSubmit,
                          showCursor: true,
                          onChanged: (pin) {
                            provider.validateOtp(pin);
                          },
                          onCompleted: (pin) {
                            provider.updateOtp(pin);
                          },
                          validator: (pin) {
                            if (pin == null || pin.isEmpty) {
                              provider.setOtpInvalid(true);
                              return 'Please enter the OTP';
                            } else if (pin.length != 4) {
                              provider.setOtpInvalid(true);
                              return 'The OTP must be 4 digits.';
                            }
                            provider.setOtpInvalid(false);
                            return null;
                          },
                        ),
                      ),
                    );
                  },
                ),

                UIHelper.verticalSpace(20.h),

                CustomGradiantButton(
                  buttonName: 'Confirm',
                  onPressed: () {
                    final otpProvider = Provider.of<OtpProvider>(
                      context,
                      listen: false,
                    );
                    if (_formKey.currentState!.validate()) {
                      signupOtpRxObj
                          .signupOtpRx(
                            email: widget.email,
                            otp: otpProvider.enteredOtp,
                          )
                          .waitingForFuture()
                          .then((success) {
                            if (success) {
                              showModalBottomSheet(
                                // ignore: use_build_context_synchronously
                                context: context,
                                isDismissible: true,

                                isScrollControlled: true,
                                backgroundColor:
                                    provider.isDarkMode
                                        ? Colors.black
                                        : Colors.white,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.vertical(
                                    top: Radius.circular(20.r),
                                  ),
                                ),
                                builder: (_) {
                                  return Padding(
                                    padding: EdgeInsets.only(
                                      left: 20.w,
                                      right: 20.w,
                                      top: 20.h,
                                      bottom:
                                          MediaQuery.of(
                                            context,
                                          ).viewInsets.bottom +
                                          20.h,
                                    ),
                                    child: Column(
                                      mainAxisSize: MainAxisSize.min,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                      children: [
                                        SvgPicture.asset(
                                          Assets.icons.checkbox,
                                          width: 40.w,
                                          height: 40.h,
                                          fit: BoxFit.cover,
                                        ),
                                        UIHelper.verticalSpace(10.h),
                                        Text(
                                          'Verification Complete',
                                          style: TextFontStyle
                                              .textStyle16c0C0C26Poppins600
                                              .copyWith(
                                                color:
                                                    provider.isDarkMode
                                                        ? Colors.white
                                                        : const Color(
                                                          0xFF212B36,
                                                        ),
                                                fontSize: 20.sp,
                                              ),
                                        ),
                                        UIHelper.verticalSpace(10.h),
                                        Text(
                                          'Your account has been successfully verified. You’ll be redirected to your account in just a moment.',
                                          textAlign: TextAlign.center,
                                          style: TextFontStyle
                                              .textStyle11c94969Poppins400
                                              .copyWith(
                                                color:
                                                    provider.isDarkMode
                                                        ? Colors.white
                                                        : const Color(
                                                          0xFF637381,
                                                        ),
                                                fontSize: 14.sp,
                                              ),
                                        ),
                                        UIHelper.verticalSpace(20.h),
                                        CustomGradiantButton(
                                          buttonName: 'Continue',
                                          onPressed: () {
                                            NavigationService.navigateToReplacement(
                                              Routes.accountTypeScreen,
                                            );
                                          },
                                        ),
                                        UIHelper.verticalSpaceLarge,
                                      ],
                                    ),
                                  );
                                },
                              );
                            }
                          });
                    }
                  },
                ),

                UIHelper.verticalSpace(20.h),
                Align(
                  alignment: Alignment.center,
                  child: Text.rich(
                    TextSpan(
                      children: [
                        TextSpan(
                          text: 'Not receive a code?',
                          style: TextFontStyle.textStyle10cFAFAFDPoppins500
                              .copyWith(
                                fontSize: 14.sp,
                                color:
                                    provider.isDarkMode
                                        ? Colors.white
                                        : const Color(0xFF454F5B),
                              ),
                        ),

                        TextSpan(
                          text: ' Resend OTP',
                          style: TextFontStyle.textStyle10cFAFAFDPoppins500
                              .copyWith(
                                fontSize: 14.sp,
                                fontWeight: FontWeight.w600,
                                decoration: TextDecoration.underline,
                                color:
                                    provider.isDarkMode
                                        ? Colors.white
                                        : const Color(0xFF161C24),
                              ),
                          recognizer:
                              TapGestureRecognizer()
                                ..onTap = () {
                                  /* NavigationService.navigateTo(
                                        Routes.signupScreen,
                                      );  */
                                },
                        ),
                      ],
                    ),
                    textAlign: TextAlign.center,
                  ),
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
