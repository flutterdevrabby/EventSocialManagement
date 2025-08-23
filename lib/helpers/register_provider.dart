import 'package:collegepark50_app/provider/sign_up_provider.dart';
import 'package:provider/provider.dart';

import '../provider/account_type_provider.dart';
import '../provider/edit_profile_providr.dart';
import '../provider/home_feed_provider.dart';
import '../provider/login_provider.dart';
import '../provider/otp_provider.dart';
import '../provider/profile_post_provider.dart';
import '../provider/register_provider.dart';
import '../provider/reset_password_provider.dart';
import '../provider/signup_otp_provider.dart';
import '../provider/theme_provider.dart';

var providers = [
  ChangeNotifierProvider<LoginProvider>(create: ((context) => LoginProvider())),
  ChangeNotifierProvider<SignupProvider>(create: ((context) => SignupProvider())),
  ChangeNotifierProvider<OtpProvider>(create: ((context) => OtpProvider())),
  ChangeNotifierProvider<ResetPasswordProvider>(create: ((context) => ResetPasswordProvider())),
  ChangeNotifierProvider<SignupOtpProvider>(create: ((context) => SignupOtpProvider())),
  ChangeNotifierProvider<AccountTypeProvider>(create: ((context) => AccountTypeProvider())),
  ChangeNotifierProvider<ThemeProvider>(create: ((context) => ThemeProvider())),
  ChangeNotifierProvider<HomeFeedProvider>(create: ((context) => HomeFeedProvider())),
  ChangeNotifierProvider<RegisterProvider>(create: ((context) => RegisterProvider())),
  ChangeNotifierProvider<ProfilePostProvider>(create: ((context) => ProfilePostProvider())),
  ChangeNotifierProvider<EditProfileProvider>(create: ((context) => EditProfileProvider())),
];
