import 'package:rxdart/rxdart.dart';

import '../features/account_type/data/model/account_type_response_model.dart';
import '../features/account_type/data/rx_post/rx.dart';
import '../features/authentication/presentation/forget_password/data/model/forget_password_response_model.dart';
import '../features/authentication/presentation/forget_password/data/rx_post/rx.dart';
import '../features/authentication/presentation/otp_screen/data/model/forget_password_otp_response_model.dart';
import '../features/authentication/presentation/otp_screen/data/model/forget_password_resent_otp_model.dart';
import '../features/authentication/presentation/otp_screen/data/rx_post/rx.dart';
import '../features/authentication/presentation/otp_screen/data/rx_post_resend/rx.dart';
import '../features/authentication/presentation/reset_password/data/model/reset_password_response_model.dart';
import '../features/authentication/presentation/reset_password/data/rx_post/rx.dart';
import '../features/authentication/presentation/sign_in/data/model/signin_response_model.dart';
import '../features/authentication/presentation/sign_in/data/rx_post/rx.dart';
import '../features/authentication/presentation/sign_up/data/model/signup_response_model.dart';
import '../features/authentication/presentation/sign_up/data/rx_post/rx.dart';
import '../features/authentication/presentation/signup_otp/data/model/signup_otp_response_model.dart';
import '../features/authentication/presentation/signup_otp/data/rx_post/rx.dart';
import '../features/home/data/model/logout_response_model.dart';
import '../features/home/data/rx_post_logout/rx.dart';
import '../features/profile/data/model/all_post_auth_user_response_model.dart';
import '../features/profile/data/rx_auth_user_post/rx.dart';

SignupRx signupRxObj = SignupRx(
  empty: SignupResponseModel(),
  dataFetcher: BehaviorSubject<SignupResponseModel>(),
);
SignupOtpRx signupOtpRxObj = SignupOtpRx(
  empty: SignupOtpResponseModel(),
  dataFetcher: BehaviorSubject<SignupOtpResponseModel>(),
);
SignInRx signInRxObj = SignInRx(
  empty: SignInResponseModel(),
  dataFetcher: BehaviorSubject<SignInResponseModel>(),
);
ForgetPasswordRx forgetPasswordRxObj = ForgetPasswordRx(
  empty: ForgetPasswordResponseModel(),
  dataFetcher: BehaviorSubject<ForgetPasswordResponseModel>(),
);
ForgetPasswordOtpRx forgetPasswordOtpRxObj = ForgetPasswordOtpRx(
  empty: ForgetPasswordOtpResponseModel(),
  dataFetcher: BehaviorSubject<ForgetPasswordOtpResponseModel>(),
);
ResetPasswordRx resetPasswordRxObj = ResetPasswordRx(
  empty: ResetPasswordResponseModel(),
  dataFetcher: BehaviorSubject<ResetPasswordResponseModel>(),
);
ForgetPasswordOtpResendRx forgetPasswordOtpResendRxObj = ForgetPasswordOtpResendRx(
  empty: ForgetPasswordResendResponseModel(),
  dataFetcher: BehaviorSubject<ForgetPasswordResendResponseModel>(),
);
LogoutRx logoutRxObj = LogoutRx(
  empty: LogoutResponseModel(),
  dataFetcher: BehaviorSubject<LogoutResponseModel>(),
);
AccountTypeRx accountTypeRxObj = AccountTypeRx(
  empty: AccountTypeResponseModel(),
  dataFetcher: BehaviorSubject<AccountTypeResponseModel>(),
);

/// Profile BottomBar Post Auth User
AuthUserPostRx authUserPostRxObj = AuthUserPostRx(
  empty: AllPostAuthUserResponseModel(),
  dataFetcher: BehaviorSubject<AllPostAuthUserResponseModel>(),
);