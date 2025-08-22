import 'dart:convert';

import 'package:dio/dio.dart';

import '../../../../../networks/dio/dio.dart';
import '../../../../../networks/endpoints.dart';
import '../../../../../networks/exception_handler/data_source.dart';
import '../model/gallery_response_model.dart';

final class GalleryApi {
  static final GalleryApi _singleton = GalleryApi._internal();
  GalleryApi._internal();
  static GalleryApi get instance => _singleton;

  Future<GalleryResponseModel> galleryApi() async {
    try {
      Response response = await getHttp(Endpoints.gallery());
      if (response.statusCode == 200 || response.statusCode == 201) {
        GalleryResponseModel data =
            GalleryResponseModel.fromRawJson(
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
