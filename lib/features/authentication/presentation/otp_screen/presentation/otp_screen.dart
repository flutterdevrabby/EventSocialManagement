import 'package:collegepark50_app/helpers/loading_helper.dart';
import 'package:collegepark50_app/helpers/ui_helpers.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pinput/pinput.dart';
import 'package:provider/provider.dart';

import '../../../../../common_widgets/custom_appbar.dart';
import '../../../../../common_widgets/custom_gradiant_button.dart';
import '../../../../../constants/text_font_style.dart';
import '../../../../../helpers/all_routes.dart';
import '../../../../../helpers/navigation_service.dart';
import '../../../../../networks/api_acess.dart';
import '../../../../../provider/otp_provider.dart';
import '../../../../../provider/theme_provider.dart';
import '../../../widgets/pinput_theme_widget.dart';

class OtpScreen extends StatefulWidget {
  final String email;
  const OtpScreen({super.key, required this.email});

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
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
                  'we send you a code for verify your email',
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
                    if (!_formKey.currentState!.validate()) {
                      return;
                    } else {
                      forgetPasswordOtpRxObj
                          .forgetPasswordOtpRx(
                            email: widget.email,
                            otp: otpProvider.enteredOtp.toString(),
                          )
                          .waitingForFuture()
                          .then((success) {
                            if (success) {
                              NavigationService.navigateToWithArgs(
                                Routes.resetPasswordScreen,
                                {"email": widget.email},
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
                                decoration: TextDecoration.underline,
                                fontSize: 14.sp,
                                fontWeight: FontWeight.w600,
                                color:
                                    provider.isDarkMode
                                        ? Colors.white
                                        : const Color(0xFF161C24),
                              ),
                          recognizer:
                              TapGestureRecognizer()
                                ..onTap = () {
                                  forgetPasswordOtpResendRxObj
                                      .forgetPasswordOtpResendRx(
                                        email: widget.email,
                                      )
                                      .waitingForFuture();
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
