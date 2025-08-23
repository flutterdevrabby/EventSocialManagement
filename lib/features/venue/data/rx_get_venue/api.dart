import 'dart:convert';
import 'package:dio/dio.dart';
import '../../../../../../networks/dio/dio.dart';
import '../../../../../../networks/endpoints.dart';
import '../../../../../../networks/exception_handler/data_source.dart';
import '../model/venue_response_model.dart';


final class VenueApi {
  static final VenueApi _singleton = VenueApi._internal();
  VenueApi._internal();

  static VenueApi get instance => _singleton;

  Future<VenueResponseModel> venueApi() async {
    try {
      Response response = await getHttp(Endpoints.venue());
      if (response.statusCode == 200 || response.statusCode == 201) {
        VenueResponseModel data = VenueResponseModel.fromRawJson(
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
