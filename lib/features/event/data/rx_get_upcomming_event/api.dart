import 'dart:convert';

import 'package:dio/dio.dart';

import '../../../../../../networks/dio/dio.dart';
import '../../../../../../networks/endpoints.dart';
import '../../../../../../networks/exception_handler/data_source.dart';
import '../models/upcomming_event_response_model.dart';

final class UpcommingEventApi {
  static final UpcommingEventApi _singleton = UpcommingEventApi._internal();
  UpcommingEventApi._internal();

  static UpcommingEventApi get instance => _singleton;

  Future<UpcommingEventResponseModel> upcommingEventApi() async {
    try {
      Response response = await getHttp(Endpoints.upcommingEvent());
      if (response.statusCode == 200 || response.statusCode == 201) {
        UpcommingEventResponseModel data = UpcommingEventResponseModel.fromRawJson(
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
