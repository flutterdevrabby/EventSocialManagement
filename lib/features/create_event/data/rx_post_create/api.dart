import 'dart:convert';
import 'dart:io';

import 'package:dio/dio.dart';

import '../../../../../../networks/dio/dio.dart';
import '../../../../../../networks/endpoints.dart';
import '../../../../../../networks/exception_handler/data_source.dart';
import '../models/create_event_response_model.dart';

final class CreateEventApi {
  static final CreateEventApi _singleton = CreateEventApi._internal();
  CreateEventApi._internal();

  static CreateEventApi get instance => _singleton;

  Future<CreateEventResponseModel> createEventApi({
    // Event Create Screen Data
    required String eventTitle,
    required String eventDescription,
    required String startDate,
    required String startTime,
    required String endDate,
    required String endTime,
    required String timeZone,
    required int isDay,
    required File? bannerImage,
    List<String>? tagList,
    String? eventStatus,

    // Venue Location screen
    required int selectedVenueId,

    // Ticket Screen
    required String ticketType,
    required String ticketDescription,
    int? isshowDescription,
    required String startTicketDate,
    required String startTicketTime,
    required String endTicketDate,
    required String endTicketTime,
    required String ticketPrice,
    String? capacityType,
    int? shareCapacity,
    int? independentCapacity,

    // Other Screen
    required String websiteLink,
    required String sku,
    required String attendeeCollection,
  }) async {
    try {
      FormData data = FormData.fromMap({
        // Event Create Screen Data
        "title": eventTitle,
        "description": eventDescription,
        "start_date": startDate,
        "start_time": startTime,
        "end_date": endDate,
        "end_time": endTime,
        "time_zone": timeZone,
        "all_day_event": isDay,
        "banner": await MultipartFile.fromFile(bannerImage!.path),
        "tags[]": tagList,
        "status": eventStatus,

        // Venue Location screen
        "venue_id": selectedVenueId,

        // Ticket Screen
        "ticket[ticket_name]": ticketType,
        "ticket[description]": ticketDescription,
        "ticket[show_description]": isshowDescription,
        "ticket[start_date]": startTicketDate,
        "ticket[start_time]": startTicketTime,
        "ticket[end_date]": endTicketDate,
        "ticket[end_time]": endTicketTime,
        "ticket[price]": ticketPrice,
        "ticket[capacity_type]": capacityType,
        "ticket[shared_capacity]": shareCapacity,
        "ticket[independent_capacity]": independentCapacity,

        // Other Screen
        "ticket[external_ticket_url]": websiteLink,
        "ticket[sku]": sku,
        "ticket[attendee_collection]": attendeeCollection,
      });
      Response response = await postHttp(Endpoints.createEvent(), data);
      if (response.statusCode == 200 || response.statusCode == 201) {
        CreateEventResponseModel data = CreateEventResponseModel.fromRawJson(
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
