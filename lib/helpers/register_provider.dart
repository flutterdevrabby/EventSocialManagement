import 'package:collegepark50_app/provider/sign_up_provider.dart';
import 'package:provider/provider.dart';

import '../provider/login_provider.dart';
import '../provider/otp_provider.dart';
import '../provider/reset_password_provider.dart';
import '../provider/signup_otp_provider.dart';

var providers = [
  ChangeNotifierProvider<LoginProvider>(create: ((context) => LoginProvider())),
  ChangeNotifierProvider<SignupProvider>(create: ((context) => SignupProvider())),
  ChangeNotifierProvider<OtpProvider>(create: ((context) => OtpProvider())),
  ChangeNotifierProvider<ResetPasswordProvider>(create: ((context) => ResetPasswordProvider())),
  ChangeNotifierProvider<SignupOtpProvider>(create: ((context) => SignupOtpProvider())),
];
