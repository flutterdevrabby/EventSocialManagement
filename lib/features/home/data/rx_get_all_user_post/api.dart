import 'dart:convert';
import 'package:dio/dio.dart';
import '../../../../../networks/dio/dio.dart';
import '../../../../../networks/endpoints.dart';
import '../../../../../networks/exception_handler/data_source.dart';
import '../model/all_user_response_model.dart';

final class UserAllPostApi {
  static final UserAllPostApi _singleton = UserAllPostApi._internal();
  UserAllPostApi._internal();
  static UserAllPostApi get instance => _singleton;

  Future<AllUserResponseModel> userAllPostApi() async {
    try {
      Response response = await getHttp(Endpoints.allUserPost());
      if (response.statusCode == 200 || response.statusCode == 201) {
        AllUserResponseModel data =
            AllUserResponseModel.fromRawJson(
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
