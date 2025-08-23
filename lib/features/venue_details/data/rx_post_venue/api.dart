import 'dart:convert';
import 'package:dio/dio.dart';
import '../../../../../../networks/dio/dio.dart';
import '../../../../../../networks/endpoints.dart';
import '../../../../../../networks/exception_handler/data_source.dart';
import '../model/venue_rating_reponse_model.dart';

final class VenueRatingApi {
  static final VenueRatingApi _singleton = VenueRatingApi._internal();
  VenueRatingApi._internal();

  static VenueRatingApi get instance => _singleton;

  Future<VenueRatingResponseModel> venueRatingApi({
    required String comment,
    required String rating,
    required int id,
  }) async {
    try {
      FormData formData = FormData.fromMap({
        "comment": comment,
        "rating": rating,
      });

      Response response = await postHttp(
        Endpoints.venueRating(id: id),
        formData,
      );
      if (response.statusCode == 200 || response.statusCode == 201) {
        VenueRatingResponseModel data = VenueRatingResponseModel.fromRawJson(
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
