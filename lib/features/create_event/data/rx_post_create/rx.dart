import 'dart:developer';
import 'dart:io';
import 'package:collegepark50_app/helpers/all_routes.dart';
import 'package:collegepark50_app/helpers/navigation_service.dart';
import 'package:dio/dio.dart';
import 'package:rxdart/rxdart.dart';
import '../../../../../../helpers/strean_cleaner.dart';
import '../../../../../../helpers/toast.dart';
import '../../../../../../networks/rx_base.dart';
import '../models/create_event_response_model.dart';
import 'api.dart';

final class CreateEventRx extends RxResponseInt<CreateEventResponseModel> {
  final api = CreateEventApi.instance;

  CreateEventRx({required super.empty, required super.dataFetcher});

  ValueStream<CreateEventResponseModel> get createEventRxStream =>
      dataFetcher.stream;

  Future<bool> createEventRx({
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
      CreateEventResponseModel data = await api.createEventApi(
        attendeeCollection: attendeeCollection,
        bannerImage: bannerImage,
        endDate: endDate,
        endTicketDate: endTicketDate,
        endTicketTime: endTicketTime,
        endTime: endTime,
        eventDescription: eventDescription,
        eventTitle: eventTitle,
        isDay: isDay,
        selectedVenueId: selectedVenueId,
        sku: sku,
        startDate: startDate,
        startTicketDate: startTicketDate,
        startTicketTime: startTicketTime,
        startTime: startTime,
        ticketDescription: ticketDescription,
        ticketPrice: ticketPrice,
        ticketType: ticketType,
        timeZone: timeZone,
        websiteLink: websiteLink,
        eventStatus: eventStatus,
        independentCapacity: independentCapacity,
        capacityType: capacityType,
        isshowDescription: isshowDescription,
        shareCapacity: shareCapacity,
        tagList: tagList,
      );
      handleSuccessWithReturn(data);
      return true;
    } catch (error) {
      return handleErrorWithReturn(error);
    }
  }

  @override
  handleSuccessWithReturn(CreateEventResponseModel data) {
    dataFetcher.sink.add(data);
    return true;
  }

  @override
  handleErrorWithReturn(dynamic error) {
    if (error is DioException) {
      final statusCode = error.response?.statusCode;
      final responseData = error.response?.data;

      switch (statusCode) {
        case 400:
          ToastUtil.showShortToast(
            title: 'Warning',
            message: responseData?["message"] ?? 'Bad Request',
          );
          break;

        case 401:
          totalDataClean();
          ToastUtil.showShortToast(
            title: 'Unauthorized',
            message: responseData?["message"] ?? 'You are not authorized.',
          );
          NavigationService.navigateToReplacement(Routes.signinScreen);
          break;

        default:
          ToastUtil.showShortToast(
            title: 'Error',
            message:
                responseData?["message"] ??
                'Something went wrong. Please try again.',
          );
          break;
      }
      log(error.toString());
      dataFetcher.sink.addError(error);
      return false;
    }
  }
}
