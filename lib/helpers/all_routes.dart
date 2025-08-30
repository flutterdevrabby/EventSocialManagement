import 'dart:io';

import 'package:collegepark50_app/features/authentication/presentation/sign_up/sign_up_screen.dart';
import 'package:flutter/cupertino.dart';

import '../common_widgets/full_screen_gallery_widget.dart';
import '../features/account_type/presentation/account_type_screen.dart';
import '../features/authentication/presentation/forget_password/forget_password_screen.dart';
import '../features/authentication/presentation/otp_screen/presentation/otp_screen.dart';
import '../features/authentication/presentation/reset_password/reset_password_screen.dart';
import '../features/authentication/presentation/sign_in/sign_in_screen.dart';
import '../features/authentication/presentation/signup_otp/presentation/signup_otp_screen.dart';
import '../features/calender/presentation/calender_screen.dart';
import '../features/connect_app/presentation/connect_app_screen.dart';
import '../features/create_event/presentation/create_event_screen.dart';
import '../features/create_event/presentation/others_screen.dart';
import '../features/create_event/presentation/ticket_screen.dart';
import '../features/create_event/presentation/venue_details_location_screen.dart';
import '../features/create_post/presentation/create_post_screen.dart';
import '../features/dashboard/presentation/dashboard_screen.dart';
import '../features/event_details/presentation/event_details_screen.dart';
import '../features/home/widgets/all_event/all_event_screen.dart';
import '../features/home/widgets/feed_tab/full_screen_video+player.dart';
import '../features/inbox/presentation/inbox_screen.dart';
import '../features/location_preference/location_preference_screen.dart';
import '../features/manage_account/presentation/manage_account_screen.dart';
import '../features/notification/notification_screen.dart';
import '../features/register/presentation/register_screen.dart';
import '../features/settings/settings_screen.dart';
import '../features/venue/presentation/venue_screen.dart';
import '../features/venue_details/presentation/venue_details_screen.dart';
import '../loading_screen.dart';
import '../navigation_screen.dart';

final class Routes {
  static final Routes _routes = Routes._internal();
  Routes._internal();
  static Routes get instance => _routes;

  /// App routes Start

  static const String signinScreen = '/signinScreen';
  static const String signupScreen = '/signupScreen';
  static const String forgetPasswordScreen = '/forgetPasswordScreen';
  static const String otpScreen = '/otpScreen';
  static const String resetPasswordScreen = '/resetPasswordScreen';
  static const String signupOtpScreen = '/signupOtpScreen';
  static const String connectAppScreen = '/connectAppScreen';
  static const String accountTypeScreen = '/accountTypeScreen';
  static const String createPostScreen = '/createPostScreen';
  static const String navigationScreen = '/navigationScreen';
  static const String allEventScreen = '/allEventScreen';
  static const String eventDetailsScreen = '/eventDetailsScreen';
  static const String fullScreenGallery = '/fullScreenGallery';
  static const String inboxScreen = '/inboxScreen';
  static const String dashboardScreen = '/dashboardScreen';
  static const String settingsScreen = '/settingsScreen';
  static const String manageAccountScreen = '/manageAccountScreen';
  static const String privacySettingScreen = '/privacySettingScreen';
  static const String locationPreferencesScreen = '/locationPreferencesScreen';
  static const String venueScreen = '/venueScreen';
  static const String venueDetailsScreen = '/venueDetailsScreen';
  static const String createEventScreen = '/createEventScreen';
  static const String venueDetailsLocationScreen =
      '/venueDetailsLocationScreen';
  static const String ticketScreen = '/ticketScreen';
  static const String othersScreen = '/othersScreen';
  static const String notificationScreen = '/notificationScreen';
  static const String registerScreen = '/registerScreen';
  static const String calenderScreen = '/calenderScreen';
  static const String loading = '/loading';
  static const String fullScreenVideoPlayer = '/fullScreenVideoPlayer';
}

final class RouteGenerator {
  static final RouteGenerator _routeGenerator = RouteGenerator._internal();
  RouteGenerator._internal();
  static RouteGenerator get instance => _routeGenerator;

  static Route<dynamic>? generateRoute(RouteSettings settings) {
    //
    switch (settings.name) {
      case Routes.fullScreenVideoPlayer:
        var args = settings.arguments as Map;
        return Platform.isAndroid
            ? _FadedTransitionRoute(
              widget: FullScreenVideoPlayer(videoPath: args["videoPath"]),
              settings: settings,
            )
            : CupertinoPageRoute(
              builder:
                  (context) =>
                      FullScreenVideoPlayer(videoPath: args["videoPath"]),
            );
      case Routes.loading:
        return Platform.isAndroid
            ? _FadedTransitionRoute(widget: Loading(), settings: settings)
            : CupertinoPageRoute(builder: (context) => Loading());
      case Routes.registerScreen:
        return Platform.isAndroid
            ? _FadedTransitionRoute(
              widget: RegisterScreen(),
              settings: settings,
            )
            : CupertinoPageRoute(builder: (context) => RegisterScreen());
      case Routes.notificationScreen:
        return Platform.isAndroid
            ? _FadedTransitionRoute(
              widget: NotificationScreen(),
              settings: settings,
            )
            : CupertinoPageRoute(builder: (context) => NotificationScreen());
      case Routes.venueDetailsScreen:
        final args = settings.arguments as Map;
        return Platform.isAndroid
            ? _FadedTransitionRoute(
              widget: VenueDetailsScreen(data: args["data"]),
              settings: settings,
            )
            : CupertinoPageRoute(
              builder: (context) => VenueDetailsScreen(data: args["data"]),
            );
      case Routes.othersScreen:
        final args = settings.arguments as Map;
        return Platform.isAndroid
            ? _FadedTransitionRoute(
              widget: OthersScreen(
                // From this data add new event screen
                eventTitle: args["eventTitle"],
                eventDescription: args["eventDescription"],
                startDate: args["startDate"],
                startTime: args["startTime"],
                endDate: args["endDate"],
                endTime: args["endTime"],
                timeZone: args["timeZone"],
                isAllDay: args["isAllDay"],
                bannerImage: args["bannerImage"],
                eventStatus: args["eventStatus"],
                tag: args["tag"],

                // From Venue Location Screen
                selectedVenueId: args["selectedVenueId"],

                // From Ticket Screen
                ticketType: args["ticketType"],
                ticketDescription: args["ticketDescription"],
                isShowDescriptionId: args["isShowDescriptionId"],
                startTicketDate: args["startTicketDate"],
                startTicketTime: args["startTicketTime"],
                endTicketDate: args["endTicketDate"],
                endTicketTime: args["endTicketTime"],
                ticketPrice: args["ticketPrice"],

                capacityType: args["capacityType"],
                shareCapacityControler: args["shareCapacityControler"],
                independentCapacityController:
                    args["independentCapacityController"],
              ),
              settings: settings,
            )
            : CupertinoPageRoute(
              builder:
                  (context) => OthersScreen(
                    // From this data add new event screen
                    eventTitle: args["eventTitle"],
                    eventDescription: args["eventDescription"],
                    startDate: args["startDate"],
                    startTime: args["startTime"],
                    endDate: args["endDate"],
                    endTime: args["endTime"],
                    timeZone: args["timeZone"],
                    isAllDay: args["isAllDay"],
                    bannerImage: args["bannerImage"],
                    eventStatus: args["eventStatus"],
                    tag: args["tag"],

                    // From Venue Location Screen
                    selectedVenueId: args["selectedVenueId"],

                    // From Ticket Screen
                    ticketType: args["ticketType"],
                    ticketDescription: args["ticketDescription"],
                    isShowDescriptionId: args["isShowDescriptionId"],
                    startTicketDate: args["startTicketDate"],
                    startTicketTime: args["startTicketTime"],
                    endTicketDate: args["endTicketDate"],
                    endTicketTime: args["endTicketTime"],
                    ticketPrice: args["ticketPrice"],
                    capacityType: args["capacityType"],
                    shareCapacityControler: args["shareCapacityControler"],
                    independentCapacityController:
                        args["independentCapacityController"],
                  ),
            );
      case Routes.ticketScreen:
        final args = settings.arguments as Map;
        return Platform.isAndroid
            ? _FadedTransitionRoute(
              widget: TicketScreen(
                // From this data add new event screen
                eventTitle: args["eventTitle"],
                eventDescription: args["eventDescription"],
                startDate: args["startDate"],
                startTime: args["startTime"],
                endDate: args["endDate"],
                endTime: args["endTime"],
                timeZone: args["timeZone"],
                isAllDay: args["isAllDay"],
                bannerImage: args["bannerImage"],
                eventStatus: args["eventStatus"],
                tag: args["tag"],
                // From Venue Location Screen
                selectedVenueId: args["selectedVenueId"],
              ),
              settings: settings,
            )
            : CupertinoPageRoute(
              builder:
                  (context) => TicketScreen(
                    // From this data add new event screen
                    eventTitle: args["eventTitle"],
                    eventDescription: args["eventDescription"],
                    startDate: args["startDate"],
                    startTime: args["startTime"],
                    endDate: args["endDate"],
                    endTime: args["endTime"],
                    timeZone: args["timeZone"],
                    isAllDay: args["isAllDay"],
                    bannerImage: args["bannerImage"],
                    eventStatus: args["eventStatus"],
                    tag: args["tag"],

                    // From Venue Location Screen
                    selectedVenueId: args["selectedVenueId"],
                  ),
            );
      case Routes.venueDetailsLocationScreen:
        final args = settings.arguments as Map;
        return Platform.isAndroid
            ? _FadedTransitionRoute(
              widget: VenueDetailsLocationScreen(
                // From this data add new event screen
                eventTitle: args["eventTitle"],
                eventDescription: args["eventDescription"],
                startDate: args["startDate"],
                startTime: args["startTime"],
                endDate: args["endDate"],
                endTime: args["endTime"],
                timeZone: args["timeZone"],
                isAllDay: args["isAllDay"],
                bannerImage: args["bannerImage"],
                eventStatus: args["eventStatus"],
                tag: args["tag"],
              ),
              settings: settings,
            )
            : CupertinoPageRoute(
              builder:
                  (context) => VenueDetailsLocationScreen(
                    // From this data add new event screen
                    eventTitle: args["eventTitle"],
                    eventDescription: args["eventDescription"],
                    startDate: args["startDate"],
                    startTime: args["startTime"],
                    endDate: args["endDate"],
                    endTime: args["endTime"],
                    timeZone: args["timeZone"],
                    isAllDay: args["isAllDay"],
                    bannerImage: args["bannerImage"],
                    eventStatus: args["eventStatus"],
                    tag: args["tag"],
                  ),
            );
      case Routes.createEventScreen:
        return Platform.isAndroid
            ? _FadedTransitionRoute(
              widget: CreateEventScreen(),
              settings: settings,
            )
            : CupertinoPageRoute(builder: (context) => CreateEventScreen());
      case Routes.venueScreen:
        return Platform.isAndroid
            ? _FadedTransitionRoute(widget: VenueScreen(), settings: settings)
            : CupertinoPageRoute(builder: (context) => VenueScreen());
      case Routes.locationPreferencesScreen:
        return Platform.isAndroid
            ? _FadedTransitionRoute(
              widget: LocationPreferencesScreen(),
              settings: settings,
            )
            : CupertinoPageRoute(
              builder: (context) => LocationPreferencesScreen(),
            );
      /*     case Routes.privacySettingScreen:
        return Platform.isAndroid
            ? _FadedTransitionRoute(
              widget: PrivacySettingScreen(),
              settings: settings,
            )
            : CupertinoPageRoute(builder: (context) => PrivacySettingScreen()); */
      case Routes.manageAccountScreen:
        return Platform.isAndroid
            ? _FadedTransitionRoute(
              widget: ManageAccountScreen(),
              settings: settings,
            )
            : CupertinoPageRoute(builder: (context) => ManageAccountScreen());
      case Routes.settingsScreen:
        return Platform.isAndroid
            ? _FadedTransitionRoute(
              widget: SettingsScreen(),
              settings: settings,
            )
            : CupertinoPageRoute(builder: (context) => SettingsScreen());
      case Routes.dashboardScreen:
        return Platform.isAndroid
            ? _FadedTransitionRoute(
              widget: DashboardScreen(),
              settings: settings,
            )
            : CupertinoPageRoute(builder: (context) => DashboardScreen());
      case Routes.inboxScreen:
        final args = settings.arguments as Map;
        return Platform.isAndroid
            ? _FadedTransitionRoute(
              widget: InboxScreen(users: args["users"]),
              settings: settings,
            )
            : CupertinoPageRoute(
              builder: (context) => InboxScreen(users: args["users"]),
            );
      case Routes.allEventScreen:
        final args = settings.arguments as Map;
        return Platform.isAndroid
            ? _FadedTransitionRoute(
              widget: AllEventScreen(
                eventTitle: args["eventTitle"],
                image: args["image"],
                musicTitle: args["musicTitle"],
                location: args["location"],
                dateTime: args["dateTime"],
                itemCount: args["itemCount"],
              ),
              settings: settings,
            )
            : CupertinoPageRoute(
              builder:
                  (context) => AllEventScreen(
                    eventTitle: args["eventTitle"],
                    image: args["image"],
                    musicTitle: args["musicTitle"],
                    location: args["location"],
                    dateTime: args["dateTime"],
                    itemCount: args["itemCount"],
                  ),
            );
      case Routes.createPostScreen:
        final args = settings.arguments as Map;
        return Platform.isAndroid
            ? _FadedTransitionRoute(
              widget: CreatePostScreen(
                content: args["content"],
                mediaList: args["mediaList"],
                isTitle: args["isTitle"],
                bottomId: args["bottomId"],
              ),
              settings: settings,
            )
            : CupertinoPageRoute(
              builder:
                  (context) => CreatePostScreen(
                    content: args["content"],
                    mediaList: args["mediaList"],
                    isTitle: args["isTitle"],
                    bottomId: args["bottomId"],
                  ),
            );
      case Routes.eventDetailsScreen:
        final args = settings.arguments as Map;
        return Platform.isAndroid
            ? _FadedTransitionRoute(
              widget: EventDetailsScreen(
                eventTitle: args["eventTitle"],
                image: args["image"],
                tagList: args["tagList"],
                totalLikes: args["totalLikes"],
                totalComments: args["totalComments"],
                totalShare: args["totalShare"],
                profileImage: args["profileImage"],
                userName: args["userName"],
                time: args["time"],
                musicTitle: args["musicTitle"],
                musicDescription: args["musicDescription"],
                dateTime: args["dateTime"],
                location: args["location"],
                organizerLogo: args["organizerLogo"],
                organizerName: args["organizerName"],
                contactNumber: args["contactNumber"],
              ),
              settings: settings,
            )
            : CupertinoPageRoute(
              builder:
                  (context) => EventDetailsScreen(
                    eventTitle: args["eventTitle"],
                    image: args["image"],
                    tagList: args["tagList"],
                    totalLikes: args["totalLikes"],
                    totalComments: args["totalComments"],
                    totalShare: args["totalShare"],
                    profileImage: args["profileImage"],
                    userName: args["userName"],
                    time: args["time"],
                    musicTitle: args["musicTitle"],
                    musicDescription: args["musicDescription"],
                    dateTime: args["dateTime"],
                    location: args["location"],
                    organizerLogo: args["organizerLogo"],
                    organizerName: args["organizerName"],
                    contactNumber: args["contactNumber"],
                  ),
            );

      case Routes.fullScreenGallery:
        final args = settings.arguments as Map;
        return Platform.isAndroid
            ? _FadedTransitionRoute(
              widget: FullScreenGallery(
                imageList: args["imageList"],
                initialIndex: args["initialIndex"],
              ),
              settings: settings,
            )
            : CupertinoPageRoute(
              builder:
                  (context) => FullScreenGallery(
                    imageList: args["imageList"],
                    initialIndex: args["initialIndex"],
                  ),
            );

      case Routes.navigationScreen:
        return Platform.isAndroid
            ? _FadedTransitionRoute(
              widget: NavigationScreen(),
              settings: settings,
            )
            : CupertinoPageRoute(builder: (context) => NavigationScreen());
      case Routes.accountTypeScreen:
        return Platform.isAndroid
            ? _FadedTransitionRoute(
              widget: AccountTypeScreen(),
              settings: settings,
            )
            : CupertinoPageRoute(builder: (context) => AccountTypeScreen());
      case Routes.connectAppScreen:
        return Platform.isAndroid
            ? _FadedTransitionRoute(
              widget: ConnectAppScreen(),
              settings: settings,
            )
            : CupertinoPageRoute(builder: (context) => ConnectAppScreen());
      case Routes.calenderScreen:
        return Platform.isAndroid
            ? _FadedTransitionRoute(
              widget: CalenderScreen(),
              settings: settings,
            )
            : CupertinoPageRoute(builder: (context) => CalenderScreen());
      case Routes.signupOtpScreen:
        final args = settings.arguments as Map;
        return Platform.isAndroid
            ? _FadedTransitionRoute(
              widget: SignupOtpScreen(email: args["email"]),
              settings: settings,
            )
            : CupertinoPageRoute(
              builder: (context) => SignupOtpScreen(email: args["email"]),
            );
      case Routes.resetPasswordScreen:
        final args = settings.arguments as Map;
        return Platform.isAndroid
            ? _FadedTransitionRoute(
              widget: ResetPasswordScreen(email: args["email"]),
              settings: settings,
            )
            : CupertinoPageRoute(
              builder: (context) => ResetPasswordScreen(email: args["email"]),
            );
      case Routes.otpScreen:
        final args = settings.arguments as Map;
        return Platform.isAndroid
            ? _FadedTransitionRoute(
              widget: OtpScreen(email: args["email"]),
              settings: settings,
            )
            : CupertinoPageRoute(
              builder: (context) => OtpScreen(email: args["email"]),
            );
      case Routes.forgetPasswordScreen:
        return Platform.isAndroid
            ? _FadedTransitionRoute(
              widget: ForgetPasswordScreen(),
              settings: settings,
            )
            : CupertinoPageRoute(builder: (context) => ForgetPasswordScreen());
      case Routes.signinScreen:
        return Platform.isAndroid
            ? _FadedTransitionRoute(widget: SigninScreen(), settings: settings)
            : CupertinoPageRoute(builder: (context) => SigninScreen());
      case Routes.signupScreen:
        return Platform.isAndroid
            ? _FadedTransitionRoute(widget: SignupScreen(), settings: settings)
            : CupertinoPageRoute(builder: (context) => SignupScreen());

      default:
        return null;
    }
  }
}

// ignore: unused_element
class _FadedTransitionRoute extends PageRouteBuilder {
  final Widget widget;
  @override
  final RouteSettings settings;

  _FadedTransitionRoute({required this.widget, required this.settings})
    : super(
        settings: settings,
        reverseTransitionDuration: const Duration(milliseconds: 1),
        pageBuilder: (
          BuildContext context,
          Animation<double> animation,
          Animation<double> secondaryAnimation,
        ) {
          return widget;
        },
        transitionDuration: const Duration(milliseconds: 1),
        transitionsBuilder: (
          BuildContext context,
          Animation<double> animation,
          Animation<double> secondaryAnimation,
          Widget child,
        ) {
          return FadeTransition(
            opacity: CurvedAnimation(parent: animation, curve: Curves.ease),
            child: child,
          );
        },
      );
}

class ScreenTitle extends StatelessWidget {
  final Widget widget;

  const ScreenTitle({super.key, required this.widget});

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder(
      tween: Tween<double>(begin: .5, end: 1),
      duration: const Duration(milliseconds: 500),
      curve: Curves.bounceIn,
      builder: (context, value, child) {
        return Opacity(opacity: value, child: child);
      },
      child: widget,
    );
  }
}
