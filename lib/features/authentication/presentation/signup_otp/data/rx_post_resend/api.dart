/* import 'dart:convert';

import 'package:dio/dio.dart';

import '../../../../../../networks/dio/dio.dart';
import '../../../../../../networks/endpoints.dart';
import '../../../../../../networks/exception_handler/data_source.dart';


final class SignupOtpResendApi {
  static final SignupOtpResendApi _singleton =
      SignupOtpResendApi._internal();
  SignupOtpResendApi._internal();

  static SignupOtpResendApi get instance => _singleton;

  Future<ForgetPasswordResendResponseModel> forgetPasswordOtpResendApi({
    required String email,
  }) async {
    try {
      FormData data = FormData.fromMap({"email": email});
      Response response = await postHttp(
        Endpoints.forgetPasswordResendOtp(),
        data,
      );
      if (response.statusCode == 200 || response.statusCode == 201) {
        ForgetPasswordResendResponseModel data =
            ForgetPasswordResendResponseModel.fromRawJson(
              json.encode(response.data),
            );
        return data;
      } else {
        // Handle non-200 status code errors
        throw DataSource.DEFAULT.getFailure();
      }
    } catch (error) {
      // Handle generic errors
      rethrow;
    }
  }
}
 */