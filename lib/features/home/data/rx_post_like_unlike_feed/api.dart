import 'dart:convert';

import 'package:dio/dio.dart';

import '../../../../networks/dio/dio.dart';
import '../../../../networks/endpoints.dart';
import '../../../../networks/exception_handler/data_source.dart';
import '../model/feed_like_unlike_response_model.dart';

final class FeedLikeUnlikeApi {
  FeedLikeUnlikeApi._internal();
  static final FeedLikeUnlikeApi _singleton = FeedLikeUnlikeApi._internal();

  static FeedLikeUnlikeApi get instance => _singleton;

  Future<FeedLikeUnlikeResponseModel> feedLikeUnlikeApi({required int id}) async {
    try {
      Response response = await postHttp(Endpoints.feedLikeUnlike(id: id));
      if (response.statusCode == 200 || response.statusCode == 201) {
        FeedLikeUnlikeResponseModel data = FeedLikeUnlikeResponseModel.fromRawJson(json.encode(response.data));
        return data;
      } else {
        throw DataSource.DEFAULT.getFailure();
      }
    } catch (e) {
      rethrow;
    }
  }
}