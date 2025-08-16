import 'dart:convert';
import 'package:dio/dio.dart';
import '../../../../../networks/dio/dio.dart';
import '../../../../../networks/endpoints.dart';
import '../../../../../networks/exception_handler/data_source.dart';
import '../model/all_post_auth_user_response_model.dart';

final class AuthUserPostApi {
  static final AuthUserPostApi _singleton = AuthUserPostApi._internal();
  AuthUserPostApi._internal();
  static AuthUserPostApi get instance => _singleton;

  Future<AllPostAuthUserResponseModel> authUserPostApi() async {
    try {
      Response response = await getHttp(Endpoints.authUserPost());
      if (response.statusCode == 200 || response.statusCode == 201) {
        AllPostAuthUserResponseModel data =
            AllPostAuthUserResponseModel.fromRawJson(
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
