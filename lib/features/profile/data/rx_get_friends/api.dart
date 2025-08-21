import 'dart:convert';

import 'package:dio/dio.dart';

import '../../../../../networks/dio/dio.dart';
import '../../../../../networks/endpoints.dart';
import '../../../../../networks/exception_handler/data_source.dart';
import '../model/friends_response_model.dart';

final class FriendsApi {
  static final FriendsApi _singleton = FriendsApi._internal();
  FriendsApi._internal();
  static FriendsApi get instance => _singleton;

  Future<FriendsResponseModel> friendsApi() async {
    try {
      Response response = await getHttp(Endpoints.friends());
      if (response.statusCode == 200 || response.statusCode == 201) {
        FriendsResponseModel data =
            FriendsResponseModel.fromRawJson(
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
