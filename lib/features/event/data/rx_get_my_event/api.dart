import 'dart:convert';

import 'package:dio/dio.dart';

import '../../../../../../networks/dio/dio.dart';
import '../../../../../../networks/endpoints.dart';
import '../../../../../../networks/exception_handler/data_source.dart';
import '../models/my_event_reponse_model.dart';

final class MyEventApi {
  static final MyEventApi _singleton = MyEventApi._internal();
  MyEventApi._internal();

  static MyEventApi get instance => _singleton;

  Future<MyEventResponseModel> myEventApi() async {
    try {
      Response response = await getHttp(Endpoints.myEvent());
      if (response.statusCode == 200 || response.statusCode == 201) {
        MyEventResponseModel data = MyEventResponseModel.fromRawJson(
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
