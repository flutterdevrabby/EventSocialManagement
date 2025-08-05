import 'dart:convert';

import 'package:dio/dio.dart';

import '../../../../../../networks/dio/dio.dart';
import '../../../../../../networks/endpoints.dart';
import '../../../../../../networks/exception_handler/data_source.dart';
import '../model/signup_response_model.dart';

final class SignupApi {
  static final SignupApi _singleton = SignupApi._internal();
  SignupApi._internal();

  static SignupApi get instance => _singleton;

  Future<SignupResponseModel> signupApi({
    required String fName,
    required String lName,
    required String email,
    required String password,
    required String passwordConfirmation,
  }) async {
    try {
      FormData data = FormData.fromMap({
        "f_name": fName,
        "l_name": lName,
        "email": email,
        "password": password,
        "password_confirmation": passwordConfirmation,
      });
      Response response = await postHttp(Endpoints.signup(), data);
      if (response.statusCode == 200 || response.statusCode == 201) {
        SignupResponseModel data = SignupResponseModel.fromRawJson(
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
