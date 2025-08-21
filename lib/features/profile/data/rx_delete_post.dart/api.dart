import 'dart:convert';

import 'package:dio/dio.dart';

import '../../../../../networks/dio/dio.dart';
import '../../../../../networks/endpoints.dart';
import '../../../../../networks/exception_handler/data_source.dart';
import '../model/post_delete_response_model.dart';

final class DeletePostApi {
  static final DeletePostApi _singleton = DeletePostApi._internal();
  DeletePostApi._internal();
  static DeletePostApi get instance => _singleton;

  Future<PostDeleteResponseModel> deletePostApi({required int postId}) async {
    try {
      Response response = await deleteHttp(Endpoints.deletePost(postId: postId));
      if (response.statusCode == 200 || response.statusCode == 201) {
        PostDeleteResponseModel data =
            PostDeleteResponseModel.fromRawJson(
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
