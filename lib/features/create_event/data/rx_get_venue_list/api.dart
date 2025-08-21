import 'dart:convert';

import 'package:dio/dio.dart';

import '../../../../../networks/dio/dio.dart';
import '../../../../../networks/endpoints.dart';
import '../../../../../networks/exception_handler/data_source.dart';

import '../models/venue_list_response_model.dart';

final class VenueListApi {
  static final VenueListApi _singleton = VenueListApi._internal();
  VenueListApi._internal();
  static VenueListApi get instance => _singleton;

  Future<VenueListResponseModel> venueListApi() async {
    try {
      Response response = await getHttp(Endpoints.venueList());
      if (response.statusCode == 200 || response.statusCode == 201) {
        VenueListResponseModel data =
            VenueListResponseModel.fromRawJson(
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
