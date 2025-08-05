import 'package:collegepark50_app/common_widgets/custom_text_form_field.dart';
import 'package:collegepark50_app/constants/app_constants.dart';
import 'package:collegepark50_app/constants/validator.dart';
import 'package:collegepark50_app/helpers/di.dart';
import 'package:collegepark50_app/helpers/loading_helper.dart';
import 'package:collegepark50_app/helpers/ui_helpers.dart';
import 'package:collegepark50_app/provider/login_provider.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';

import '../../../../common_widgets/custom_appbar.dart';
import '../../../../common_widgets/custom_gradiant_button.dart';
import '../../../../common_widgets/social_widget.dart';
import '../../../../constants/text_font_style.dart';
import '../../../../gen/assets.gen.dart';
import '../../../../helpers/all_routes.dart';
import '../../../../helpers/navigation_service.dart';
import '../../../../networks/api_acess.dart';
import '../../../../provider/theme_provider.dart';

class SigninScreen extends StatefulWidget {
  const SigninScreen({super.key});

  @override
  State<SigninScreen> createState() => _SigninScreenState();
}

class _SigninScreenState extends State<SigninScreen> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeProvider>(
      builder: (context, provider, child) {
        bool isDarkMode = provider.isDarkMode;
        return Scaffold(
          appBar: CustomAppBar(
            actions: [],
            titleText: 'Sign In',
            centerTitle: false,
            isDarkMode: provider.isDarkMode,
          ),
          body: SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            physics: BouncingScrollPhysics(),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  UIHelper.verticalSpace(10.h),

                  Text(
                    'Sign In now to begin an amazing journey',
                    style: TextFontStyle.textStyle11c94969Poppins400.copyWith(
                      color:
                          isDarkMode ? Colors.white : const Color(0xFF454F5B),
                      fontSize: 14.sp,
                    ),
                  ),

                  UIHelper.verticalSpace(20.h),

                  Text(
                    'Sign In Your Account',
                    style: TextFontStyle.textStyle11c94969Poppins400.copyWith(
                      color:
                          isDarkMode ? Colors.white : const Color(0xFF161C24),
                      fontSize: 18.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),

                  UIHelper.verticalSpace(20.h),

                  // Email
                  Text(
                    'Email',
                    style: TextFontStyle.textStyle14c111A2CPoppins500.copyWith(
                      color:
                          isDarkMode ? Colors.white : const Color(0xFF111A2C),
                    ),
                  ),
                  UIHelper.verticalSpace(8.h),
                  CustomTextFormField(
                    isDarkMode: provider.isDarkMode,
                    controller: _emailController,
                    hintText: 'Email',
                    validator: emailValidator,
                    keyboardType: TextInputType.emailAddress,
                    textInputAction: TextInputAction.next,
                  ),

                  UIHelper.verticalSpace(12.h),
                  // Password
                  Text(
                    'Password',
                    style: TextFontStyle.textStyle14c111A2CPoppins500.copyWith(
                      color:
                          isDarkMode ? Colors.white : const Color(0xFF111A2C),
                    ),
                  ),
                  UIHelper.verticalSpace(8.h),
                  Consumer<LoginProvider>(
                    builder: (context, provider, child) {
                      return CustomTextFormField(
                        isDarkMode: isDarkMode,
                        obscureText: !provider.passwordVisible,
                        validator: passwordValidator,
                        keyboardType: TextInputType.visiblePassword,
                        controller: _passwordController,
                        hintText: 'Password',
                        suffixIcon: IconButton(
                          onPressed: provider.togglePasswordVisibility,
                          icon: SvgPicture.asset(
                            provider.passwordVisible
                                ? Assets.icons.eyeOn
                                : Assets.icons.eyeOff,
                            width: 20.w,
                            height: 20.h,
                            fit: BoxFit.none,
                          ),
                        ),

                        textInputAction: TextInputAction.next,
                      );
                    },
                  ),

                  UIHelper.verticalSpace(16.h),

                  InkWell(
                    onTap: () {
                      NavigationService.navigateTo(Routes.forgetPasswordScreen);
                    },
                    child: Text(
                      'Forgot Password?',
                      textAlign: TextAlign.right,
                      style: TextFontStyle.textStyle14c000000Poppins500
                          .copyWith(
                            fontWeight: FontWeight.w600,
                            color: const Color(0xFFF54550),
                          ),
                    ),
                  ),

                  UIHelper.verticalSpace(20.h),

                  CustomGradiantButton(
                    buttonName: 'Sign In',
                    onPressed: () {
                      if (!_formKey.currentState!.validate()) {
                        return;
                      } else {
                        signInRxObj
                            .signInRx(
                              email: _emailController.text.toString(),
                              password: _passwordController.text.toString(),
                            )
                            .waitingForFuture()
                            .then((success) {
                              if (success) {
                                // Check role
                                // Based on role go to each route
                                if (appData.read(kKeyRole) == null ||
                                    appData.read(kKeyRole) == '') {
                                  NavigationService.navigateToUntilReplacement(
                                    Routes.accountTypeScreen,
                                  );
                                } else {
                                  NavigationService.navigateToUntilReplacement(
                                    Routes.navigationScreen,
                                  );
                                }
                              }
                            });
                      }
                    },
                  ),

                  UIHelper.verticalSpace(16.h),

                  Align(
                    alignment: Alignment.center,
                    child: Text(
                      'Or sign in with',
                      textAlign: TextAlign.center,
                      style: TextFontStyle.textStyle14c0C0C26Poppins400
                          .copyWith(
                            color:
                                provider.isDarkMode
                                    ? Colors.white
                                    : const Color(0xFF212B36),
                          ),
                    ),
                  ),
                  UIHelper.verticalSpace(12.h),

                  SocialWidget(applePressed: () {}, googlePressed: () {}),

                  UIHelper.verticalSpace(30.h),

                  Align(
                    alignment: Alignment.center,
                    child: Text.rich(
                      textAlign: TextAlign.center,
                      TextSpan(
                        text: "Don't have an account? ",
                        style: TextFontStyle.textStyle14c0C0C26Poppins400
                            .copyWith(
                              color:
                                  provider.isDarkMode
                                      ? Colors.white
                                      : const Color(0xFF454F5B),
                            ),
                        children: <TextSpan>[
                          TextSpan(
                            text: 'SIGN UP',
                            style: TextFontStyle.textStyle14c0C0C26Poppins400
                                .copyWith(
                                  color:
                                      provider.isDarkMode
                                          ? const Color(0xFFF54550)
                                          : const Color(0xFF16171D),
                                  decoration: TextDecoration.underline,
                                  fontWeight: FontWeight.w700,
                                ),

                            recognizer:
                                TapGestureRecognizer()
                                  ..onTap = () {
                                    NavigationService.navigateToUntilReplacement(
                                      Routes.signupScreen,
                                    );
                                  },
                          ),
                        ],
                      ),
                    ),
                  ),

                  UIHelper.verticalSpaceLarge,
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
