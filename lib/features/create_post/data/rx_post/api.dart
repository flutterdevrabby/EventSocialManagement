/* import 'dart:convert';

import 'package:dio/dio.dart';

import '../../../../../../networks/dio/dio.dart';
import '../../../../../../networks/endpoints.dart';
import '../../../../../../networks/exception_handler/data_source.dart';
import '../model/create_post_response_model.dart';

final class CreatePostApi {
  static final CreatePostApi _singleton = CreatePostApi._internal();
  CreatePostApi._internal();

  static CreatePostApi get instance => _singleton;

  Future<CreatePostResponseModel> createPostApi({
    required String content,
    required List imageList,
    required List videosList,
  }) async {
    try {
      FormData data = FormData.fromMap({"content": content, "images[]": imageList,  "videos[]": imageList});
      Response response = await postHttp(Endpoints.signIn(), data);
      if (response.statusCode == 200 || response.statusCode == 201) {
        CreatePostResponseModel data = CreatePostResponseModel.fromRawJson(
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