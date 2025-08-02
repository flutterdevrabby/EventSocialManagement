import 'package:rxdart/rxdart.dart';

import '../features/auth/presentation/sign_up/data/model/signup_response_model.dart';
import '../features/auth/presentation/sign_up/data/rx_post/rx.dart';

SignupRx signupRxObj = SignupRx(
  empty: SignupResponseModel(),
  dataFetcher: BehaviorSubject<SignupResponseModel>(),
);
