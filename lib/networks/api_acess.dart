import 'package:collegepark50_app/features/home/data/rx_get_all_like/rx.dart';
import 'package:rxdart/rxdart.dart';

import '../features/account_type/data/model/account_type_response_model.dart';
import '../features/account_type/data/rx_post/rx.dart';
import '../features/authentication/presentation/forget_password/data/model/forget_password_response_model.dart';
import '../features/authentication/presentation/forget_password/data/rx_post/rx.dart';
import '../features/authentication/presentation/otp_screen/data/model/forget_password_otp_response_model.dart';
import '../features/authentication/presentation/otp_screen/data/model/forget_password_resent_otp_model.dart';
import '../features/authentication/presentation/otp_screen/data/rx_post/rx.dart';
import '../features/authentication/presentation/otp_screen/data/rx_post_resend/rx.dart';
import '../features/authentication/presentation/reset_password/data/model/reset_password_response_model.dart';
import '../features/authentication/presentation/reset_password/data/rx_post/rx.dart';
import '../features/authentication/presentation/sign_in/data/model/signin_response_model.dart';
import '../features/authentication/presentation/sign_in/data/rx_post/rx.dart';
import '../features/authentication/presentation/sign_up/data/model/signup_response_model.dart';
import '../features/authentication/presentation/sign_up/data/rx_post/rx.dart';
import '../features/authentication/presentation/signup_otp/data/model/signup_otp_response_model.dart';
import '../features/authentication/presentation/signup_otp/data/rx_post/rx.dart';
import '../features/chat/data/model/chat_list_response_model.dart';
import '../features/chat/data/rx_get_chat_list/rx.dart';
import '../features/create_event/data/models/create_event_response_model.dart';
import '../features/create_event/data/models/venue_list_response_model.dart';
import '../features/create_event/data/rx_get_venue_list/rx.dart';
import '../features/create_event/data/rx_post_create/rx.dart';
import '../features/create_post/data/model/create_post_response_model.dart';
import '../features/create_post/data/rx_post/rx.dart';
import '../features/event/data/models/all_event_response_model.dart';
import '../features/event/data/models/delete_event_response_model.dart';
import '../features/event/data/models/my_event_reponse_model.dart';
import '../features/event/data/models/past_event_response_model.dart';
import '../features/event/data/models/upcomming_event_response_model.dart';
import '../features/event/data/rx_delete_event/rx.dart';
import '../features/event/data/rx_get_all_event/rx.dart';
import '../features/event/data/rx_get_my_event/rx.dart';
import '../features/event/data/rx_get_past_event/rx.dart';
import '../features/event/data/rx_get_upcomming_event/rx.dart';
import '../features/home/data/model/all_user_response_model.dart';

import '../features/home/data/model/feed_all_comments_response_model.dart';
import '../features/home/data/model/feed_all_like_response_mode.dart';
import '../features/home/data/model/feed_like_unlike_response_model.dart';
import '../features/home/data/model/logout_response_model.dart';
import '../features/home/data/rx_get_all_comments/rx.dart';
import '../features/home/data/rx_get_all_user_post/rx.dart';
import '../features/home/data/rx_post_like_unlike_feed/rx.dart';
import '../features/home/data/rx_post_logout/rx.dart';
import '../features/inbox/data/model/chat_conversion_response_model.dart';
import '../features/inbox/data/model/send_message_response_model.dart';
import '../features/inbox/data/rx_get_conversion/rx.dart';
import '../features/inbox/data/rx_post_send_message/rx.dart';
import '../features/location_preference/data/model/location_preferences_response_model.dart';
import '../features/location_preference/data/rx_post/rx.dart';
import '../features/manage_account/data/model/profile_response_model.dart';
import '../features/manage_account/data/model/update_profile_response.dart';
import '../features/manage_account/data/rx_get_profile/rx.dart';
import '../features/manage_account/data/rx_post_profile/rx.dart';
import '../features/profile/data/model/followers_response_model.dart';
import '../features/profile/data/model/following_response_model.dart';
import '../features/profile/data/model/friends_response_model.dart';
import '../features/profile/data/model/gallery_response_model.dart';
import '../features/profile/data/model/post_delete_response_model.dart';
import '../features/profile/data/model/user_response_model.dart';
import '../features/profile/data/rx_delete_post.dart/rx.dart';
import '../features/profile/data/rx_get_followers/rx.dart';
import '../features/profile/data/rx_get_following/rx.dart';
import '../features/profile/data/rx_get_friends/rx.dart';
import '../features/profile/data/rx_get_gallery/rx.dart';
import '../features/profile/data/rx_get_user_post/rx.dart';
import '../features/venue/data/model/venue_response_model.dart';
import '../features/venue/data/rx_get_venue/rx.dart';
import '../features/venue_details/data/model/venue_rating_reponse_model.dart';
import '../features/venue_details/data/rx_post_venue/rx.dart';

SignupRx signupRxObj = SignupRx(
  empty: SignupResponseModel(),
  dataFetcher: BehaviorSubject<SignupResponseModel>(),
);
SignupOtpRx signupOtpRxObj = SignupOtpRx(
  empty: SignupOtpResponseModel(),
  dataFetcher: BehaviorSubject<SignupOtpResponseModel>(),
);
SignInRx signInRxObj = SignInRx(
  empty: SignInResponseModel(),
  dataFetcher: BehaviorSubject<SignInResponseModel>(),
);
ForgetPasswordRx forgetPasswordRxObj = ForgetPasswordRx(
  empty: ForgetPasswordResponseModel(),
  dataFetcher: BehaviorSubject<ForgetPasswordResponseModel>(),
);
ForgetPasswordOtpRx forgetPasswordOtpRxObj = ForgetPasswordOtpRx(
  empty: ForgetPasswordOtpResponseModel(),
  dataFetcher: BehaviorSubject<ForgetPasswordOtpResponseModel>(),
);
ResetPasswordRx resetPasswordRxObj = ResetPasswordRx(
  empty: ResetPasswordResponseModel(),
  dataFetcher: BehaviorSubject<ResetPasswordResponseModel>(),
);
ForgetPasswordOtpResendRx forgetPasswordOtpResendRxObj =
    ForgetPasswordOtpResendRx(
      empty: ForgetPasswordResendResponseModel(),
      dataFetcher: BehaviorSubject<ForgetPasswordResendResponseModel>(),
    );
LogoutRx logoutRxObj = LogoutRx(
  empty: LogoutResponseModel(),
  dataFetcher: BehaviorSubject<LogoutResponseModel>(),
);
AccountTypeRx accountTypeRxObj = AccountTypeRx(
  empty: AccountTypeResponseModel(),
  dataFetcher: BehaviorSubject<AccountTypeResponseModel>(),
);

FeedAllLikeRx feedAllLikeRxObj = FeedAllLikeRx(
  empty: FeedAllLikeResponseModel(),
  dataFetcher: BehaviorSubject<FeedAllLikeResponseModel>(),
);
FeedAllCommentsRx feedAllCommentsRxObj = FeedAllCommentsRx(
  empty: FeedAllCommentsResponseModel(),
  dataFetcher: BehaviorSubject<FeedAllCommentsResponseModel>(),
);

/// Profile BottomBar Post Auth User
UserPostRx authUserPostRxObj = UserPostRx(
  empty: UserResponseModel(),
  dataFetcher: BehaviorSubject<UserResponseModel>(),
);

DeletePostRx deletePostRxObj = DeletePostRx(
  empty: PostDeleteResponseModel(),
  dataFetcher: BehaviorSubject<PostDeleteResponseModel>(),
);

FriendsRx friendsRxObj = FriendsRx(
  empty: FriendsResponseModel(),
  dataFetcher: BehaviorSubject<FriendsResponseModel>(),
);
FollowersRx followersRxObj = FollowersRx(
  empty: FollowersResponseModel(),
  dataFetcher: BehaviorSubject<FollowersResponseModel>(),
);
FollowingRx followingRxObj = FollowingRx(
  empty: FollowingResponseModel(),
  dataFetcher: BehaviorSubject<FollowingResponseModel>(),
);
GalleryRx galleryRxObj = GalleryRx(
  empty: GalleryResponseModel(),
  dataFetcher: BehaviorSubject<GalleryResponseModel>(),
);

// Home BottomBar
UserAllPostRx userAllPostRxObj = UserAllPostRx(
  empty: AllUserResponseModel(),
  dataFetcher: BehaviorSubject<AllUserResponseModel>(),
);
FeedLikeUnlikeRx feedLikeUnlikeRxObj = FeedLikeUnlikeRx(
  empty: FeedLikeUnlikeResponseModel(),
  dataFetcher: BehaviorSubject<FeedLikeUnlikeResponseModel>(),
);

// Event Screen

AllEventRx allEventRxObj = AllEventRx(
  empty: AllEventResponseModel(),
  dataFetcher: BehaviorSubject<AllEventResponseModel>(),
);
UpcommingEventRx upcommingEventRxObj = UpcommingEventRx(
  empty: UpcommingEventResponseModel(),
  dataFetcher: BehaviorSubject<UpcommingEventResponseModel>(),
);
PastEventRx pastEventRxObj = PastEventRx(
  empty: PastEventResponseModel(),
  dataFetcher: BehaviorSubject<PastEventResponseModel>(),
);
MyEventRx myEventRxObj = MyEventRx(
  empty: MyEventResponseModel(),
  dataFetcher: BehaviorSubject<MyEventResponseModel>(),
);
VenueListRx venueListRxObj = VenueListRx(
  empty: VenueListResponseModel(),
  dataFetcher: BehaviorSubject<VenueListResponseModel>(),
);
CreateEventRx createEventRxObj = CreateEventRx(
  empty: CreateEventResponseModel(),
  dataFetcher: BehaviorSubject<CreateEventResponseModel>(),
);

// Venue
VenueRx venueRxObj = VenueRx(
  empty: VenueResponseModel(),
  dataFetcher: BehaviorSubject<VenueResponseModel>(),
);
VenueRatingRx venueRatingRxObj = VenueRatingRx(
  empty: VenueRatingResponseModel(),
  dataFetcher: BehaviorSubject<VenueRatingResponseModel>(),
);
ProfileRx profileRxObj = ProfileRx(
  empty: ProfileResponseModel(),
  dataFetcher: BehaviorSubject<ProfileResponseModel>(),
);
UpdateProfileRx updateProfileRxObj = UpdateProfileRx(
  empty: UpdateProfileResponseModel(),
  dataFetcher: BehaviorSubject<UpdateProfileResponseModel>(),
);

// Create Post

CreatePostRx createPostRxObj = CreatePostRx(
  empty: CreatePostResponseModel(),
  dataFetcher: BehaviorSubject<CreatePostResponseModel>(),
);

//
LocationPreferencesRx locationPreferencesRxxObj = LocationPreferencesRx(
  empty: LocationPreferencesResponseModel(),
  dataFetcher: BehaviorSubject<LocationPreferencesResponseModel>(),
);

ChatListRx chatListRxObj = ChatListRx(
  empty: ChatListResponseModel(),
  dataFetcher: BehaviorSubject<ChatListResponseModel>(),
);

SendMessageRx sendMessageRxObj = SendMessageRx(
  empty: SendMessageResponseModel(),
  dataFetcher: BehaviorSubject<SendMessageResponseModel>(),
);

ChatConversionRx chatConversionRxObj = ChatConversionRx(
  empty: ChatConversionResponseModel(),
  dataFetcher: BehaviorSubject<ChatConversionResponseModel>(),
);
DeleteEventRx deleteEventRxObj = DeleteEventRx(
  empty: DeleteEventResponseModel(),
  dataFetcher: BehaviorSubject<DeleteEventResponseModel>(),
);


