import 'package:rxdart/rxdart.dart';

import '../features/auth/presentation/sign_in/data/model/signin_response_model.dart';
import '../features/auth/presentation/sign_in/data/rx_post/rx.dart';
import '../features/auth/presentation/sign_up/data/model/signup_response_model.dart';
import '../features/auth/presentation/sign_up/data/rx_post/rx.dart';
import '../features/auth/presentation/signup_otp/data/model/signup_otp_response_model.dart';
import '../features/auth/presentation/signup_otp/data/rx_post/rx.dart';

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
