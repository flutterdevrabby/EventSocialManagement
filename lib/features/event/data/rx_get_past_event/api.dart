import 'dart:convert';

import 'package:dio/dio.dart';

import '../../../../../../networks/dio/dio.dart';
import '../../../../../../networks/endpoints.dart';
import '../../../../../../networks/exception_handler/data_source.dart';
import '../models/past_event_response_model.dart';

final class PastEventApi {
  static final PastEventApi _singleton = PastEventApi._internal();
  PastEventApi._internal();

  static PastEventApi get instance => _singleton;

  Future<PastEventResponseModel> pastEventApi() async {
    try {
      Response response = await getHttp(Endpoints.pastEvent());
      if (response.statusCode == 200 || response.statusCode == 201) {
        PastEventResponseModel data = PastEventResponseModel.fromRawJson(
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
