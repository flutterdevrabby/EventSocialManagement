import 'dart:convert';

import 'package:dio/dio.dart';

import '../../../../../networks/dio/dio.dart';
import '../../../../../networks/endpoints.dart';
import '../../../../../networks/exception_handler/data_source.dart';
import '../model/user_response_model.dart';

final class UserPostApi {
  static final UserPostApi _singleton = UserPostApi._internal();
  UserPostApi._internal();
  static UserPostApi get instance => _singleton;

  Future<UserResponseModel> userPostApi() async {
    try {
      Response response = await getHttp(Endpoints.userPost());
      if (response.statusCode == 200 || response.statusCode == 201) {
        UserResponseModel data =
            UserResponseModel.fromRawJson(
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
