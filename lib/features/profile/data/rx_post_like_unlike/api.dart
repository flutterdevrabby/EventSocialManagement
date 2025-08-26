/* import 'dart:convert';

import 'package:dio/dio.dart';

import '../../../../../networks/dio/dio.dart';
import '../../../../../networks/endpoints.dart';
import '../../../../../networks/exception_handler/data_source.dart';
import '../model/like_unlike_response_model.dart';

final class LikeUnlikeApi {
  static final LikeUnlikeApi _singleton = LikeUnlikeApi._internal();
  LikeUnlikeApi._internal();
  static LikeUnlikeApi get instance => _singleton;

  Future<LikeUnlikeResponseModel> likeUnlikeApi({required int postId}) async {
    try {
      Response response = await postHttp(Endpoints.likeUnlikePost(postId: postId));
      if (response.statusCode == 200 || response.statusCode == 201) {
        LikeUnlikeResponseModel data =
            LikeUnlikeResponseModel.fromRawJson(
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