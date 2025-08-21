import 'dart:convert';

import 'package:dio/dio.dart';

import '../../../../../networks/dio/dio.dart';
import '../../../../../networks/endpoints.dart';
import '../../../../../networks/exception_handler/data_source.dart';
import '../model/followers_response_model.dart';

final class FollowersApi {
  static final FollowersApi _singleton = FollowersApi._internal();
  FollowersApi._internal();
  static FollowersApi get instance => _singleton;

  Future<FollowersResponseModel> followersApi() async {
    try {
      Response response = await getHttp(Endpoints.followers());
      if (response.statusCode == 200 || response.statusCode == 201) {
        FollowersResponseModel data =
            FollowersResponseModel.fromRawJson(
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
