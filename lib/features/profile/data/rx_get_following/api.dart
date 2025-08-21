import 'dart:convert';

import 'package:dio/dio.dart';

import '../../../../../networks/dio/dio.dart';
import '../../../../../networks/endpoints.dart';
import '../../../../../networks/exception_handler/data_source.dart';
import '../model/following_response_model.dart';

final class FollowingApi {
  static final FollowingApi _singleton = FollowingApi._internal();
  FollowingApi._internal();
  static FollowingApi get instance => _singleton;

  Future<FollowingResponseModel> followingApi() async {
    try {
      Response response = await getHttp(Endpoints.followings());
      if (response.statusCode == 200 || response.statusCode == 201) {
        FollowingResponseModel data =
            FollowingResponseModel.fromRawJson(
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
