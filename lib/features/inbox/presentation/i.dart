/* import 'dart:async';
import 'dart:convert';
import 'dart:developer';

import 'package:dart_pusher_channels/dart_pusher_channels.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:lorenzobook70_app/common_widget/custom_network_image.dart';
import 'package:lorenzobook70_app/constants/app_constants.dart';
import 'package:lorenzobook70_app/constants/text_font_style.dart';
import 'package:lorenzobook70_app/features/inbox/model/inbox_message_response.dart';
import 'package:lorenzobook70_app/gen/assets.gen.dart';
import 'package:lorenzobook70_app/gen/colors.gen.dart';
import 'package:lorenzobook70_app/helpers/all_routes.dart';
import 'package:lorenzobook70_app/helpers/navigation_service.dart';
import 'package:lorenzobook70_app/helpers/ui_helpers.dart';
import 'package:lorenzobook70_app/networks/api_access.dart';
import 'package:zego_uikit/zego_uikit.dart';
import 'package:zego_uikit_prebuilt_call/zego_uikit_prebuilt_call.dart';

import '../../../helpers/di.dart';
import 'widget/receiver_message_widget.dart';
import 'widget/sender_message_widget.dart';

class InboxScreen extends StatefulWidget {
  final String name;
  final String image;
  final int id;
  final int? roomId;
  const InboxScreen({
    super.key,
    required this.name,
    required this.image,
    required this.id,
    this.roomId,
  });

  @override
  State<InboxScreen> createState() => _InboxScreenState();
}

class _InboxScreenState extends State<InboxScreen> {
  final _messageController = TextEditingController();

  // Socket Connect

  final ScrollController _scrollController = ScrollController();
  PusherChannelsClient? client;
  StreamSubscription? connectionSubs;
  StreamSubscription<ChannelReadEvent>? somePrivateChannelEventSubs;
  late final String userToken;
  List<Chat> cList = [];

  @override
  void initState() {
    super.initState();

    _messageController.addListener(() {
      setState(() {});
    });
    userToken = appData.read(kKeyAccessToken);
    connect();
    getInboxRx.getInboxMessage(id: widget.id);
    // onUserLogin();
  }

  @override
  void dispose() {
    _scrollController.dispose();
    connectionSubs?.cancel();
    somePrivateChannelEventSubs?.cancel();
    client?.disconnect();
    cList.clear();
    super.dispose();
  }

  void connect() async {
    const hostOptions = PusherChannelsOptions.fromHost(
      scheme: 'wss',
      host: 'chatspeedx.com',
      key: 'vjjzmvc9sohngg3khsbp',
      shouldSupplyMetadataQueries: true,
      metadata: PusherChannelsOptionsMetadata.byDefault(),
      port: 8081,
    );
    client = PusherChannelsClient.websocket(
      options: hostOptions,
      connectionErrorHandler: (exception, trace, refresh) async {
        log("Connection error: $exception", error: trace);
        refresh();
      },
    );

    log("Room id =====> ${widget.roomId}");
    log("User id =====> ${widget.id}");

    final myPrivateChannel = client!.privateChannel(
      "private-chat-room.${widget.roomId}",
      authorizationDelegate:
          EndpointAuthorizableChannelTokenAuthorizationDelegate.forPrivateChannel(
            authorizationEndpoint: Uri.parse(
              "https://chatspeedx.com/api/broadcasting/auth",
            ),
            headers: {"Authorization": "Bearer $userToken"},
          ),
    );

    connectionSubs = client!.onConnectionEstablished.listen((_) {
      log('Connected to server');
      myPrivateChannel.subscribeIfNotUnsubscribed();
    });

    somePrivateChannelEventSubs = myPrivateChannel
        .bind('App\\Events\\MessageSendEvent')
        .listen((event) {
          final messageData = json.decode(event.data);
          log("Received data: $messageData");

          final newMessage = Chat(
            senderId: messageData['data']['sender_id'],
            receiverId: messageData['data']['receiver_id'],
            text: messageData['data']['text'],
            sender: Receiver(
              id: messageData['data']['sender']['id'],
              firstName: messageData['data']['sender']['first_name'],
              lastName: messageData["data"]['sender']['last_name'],
              cover: messageData['data']['sender']['cover'],
            ),
          );

          setState(() {
            cList.insert(0, newMessage);
          });
        });

    client!.connect();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(60.h),
        child: AppBar(
          backgroundColor: AppColors.cFFFFFF,
          automaticallyImplyLeading: false,
          title: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              GestureDetector(
                onTap: () {
                  NavigationService.navigateTo(Routes.newGroupInfoScreen);
                },
                child: Row(
                  children: [
                    InkWell(
                      onTap: () {
                        NavigationService.goBack;
                      },
                      child: Icon(Icons.arrow_back_ios_rounded),
                    ),
                    UIHelper.horizontalSpace(6.w),

                    ClipOval(
                      child: CustomNetworkImageWidget(
                        width: 40.w,
                        height: 40.h,
                        urls: widget.image,
                        noImageUrl: Assets.images.userImage.path,
                      ),
                    ),
                    UIHelper.horizontalSpace(12.w),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          widget.name,
                          style: TextFontStyle.headline16w700c454545Poppins,
                        ),
                        Text(
                          "Online",
                          style: TextFontStyle.headline12w500cA9A9A9Poppins,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Row(
                spacing: 12.w,
                children: [
                  InkWell(
                    onTap: () {
                      log("Audio Call Click");
                      ZegoSendCallInvitationButton(
                        isVideoCall: false,
                        //You need to use the resourceID that you created in the subsequent steps.
                        //Please continue reading this document.
                        // resourceID: "zegouikit_call",
                        invitees: [
                          ZegoUIKitUser(
                            id: widget.id.toString(),
                            name: widget.name,
                          ),
                        ],
                      );
                    },
                    child: SvgPicture.asset(
                      Assets.icons.blackPhone,
                      width: 24.w,
                    ),
                  ),
                  InkWell(
                    onTap: actionButton,
                    child: SvgPicture.asset(
                      Assets.icons.videocamera,
                      width: 24.w,
                    ),
                  ),
                  ContactPopupMenu(
                    onSelected: (value) {
                      if (value == 'mute') {
                        showMenu<String>(
                          context: context,
                          position: const RelativeRect.fromLTRB(10, 10, 00, 00),
                          items: [
                            PopupMenuItem<String>(
                              value: 'Back',
                              child: GestureDetector(
                                onTap: () {
                                  NavigationService.goBack;
                                },
                                child: Row(
                                  children: [
                                    SvgPicture.asset(
                                      Assets.icons.arrowBack,
                                      width: 20.w,
                                    ),
                                    UIHelper.horizontalSpace(12.w),
                                    Text(
                                      'Back',
                                      style:
                                          TextFontStyle
                                              .headline14w500c454545Poppins,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            PopupMenuItem<String>(
                              value: 'Disable Sound',
                              child: Row(
                                children: [
                                  SvgPicture.asset(
                                    Assets.icons.musicNote,
                                    width: 20.w,
                                  ),
                                  UIHelper.horizontalSpace(12.w),
                                  Text(
                                    'Disable Sound',
                                    style:
                                        TextFontStyle
                                            .headline14w500c454545Poppins,
                                  ),
                                ],
                              ),
                            ),
                            PopupMenuItem<String>(
                              value: 'Mute for',
                              child: GestureDetector(
                                onTap: () {
                                  _showMyBottomSheet(context);
                                },
                                child: Row(
                                  children: [
                                    SvgPicture.asset(
                                      Assets.icons.mute,
                                      width: 20.w,
                                    ),
                                    UIHelper.horizontalSpace(12.w),
                                    Text(
                                      'Mute for',
                                      style:
                                          TextFontStyle
                                              .headline14w500c454545Poppins,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            PopupMenuItem<String>(
                              value: 'Mute Forever',
                              child: Row(
                                children: [
                                  SvgPicture.asset(
                                    Assets.icons.mutelinear,
                                    width: 20.w,
                                  ),
                                  UIHelper.horizontalSpace(12.w),
                                  Text(
                                    'Mute Forever',
                                    style: TextFontStyle
                                        .headline14w500c454545Poppins
                                        .copyWith(color: AppColors.cCC0B49),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        );
                        // .then((value) {
                        //   if (value != null) {
                        //     setState(() {
                        //       selectedLanguage = value;
                        //     });
                        //   }
                        // });
                      } else if (value == 'search') {
                        log("search");
                      } else if (value == 'clear') {
                        log("clear");
                      } else if (value == 'delete') {
                        log("delete");
                      }
                    },
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
      body: Container(
        padding: EdgeInsets.zero,
        width: double.maxFinite,
        height: double.maxFinite,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage(Assets.images.wallpaper.path),
            fit: BoxFit.cover,
          ),
        ),
        child: StreamBuilder(
          stream: getInboxRx.getInboxStream,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return Center(child: CircularProgressIndicator());
            } else if (snapshot.hasData) {
              InboxMessageResponse response = snapshot.data;
              if (cList.isEmpty) {
                cList = List.from(response.data!.chat!.reversed);
              }
              return ListView.builder(
                reverse: true,
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                itemCount: cList.length,
                itemBuilder: (context, index) {
                  final data = cList[index];
                  log("My User ID is ========> ${data.senderId}");
                  return data.senderId == appData.read(KKeyUserId)
                      ? SenderMessageWidget(message: data.text ?? "")
                      : ReceiverMessageWidget(
                        message: data.text ?? "",
                        // avater: data.receiver?.cover ?? "",
                      );
                },
              );
            } else {
              return SizedBox.shrink();
            }
          },
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            children: [
              Expanded(
                child: TextField(
                  style: TextFontStyle.headline14w400c414042Poppins.copyWith(
                    color: AppColors.c454545,
                  ),
                  controller: _messageController,
                  decoration: InputDecoration(
                    fillColor: Colors.white,
                    hintText: 'Type a message',
                    hintStyle: TextFontStyle.headline14w400c414042Poppins,
                    enabledBorder: OutlineInputBorder(
                      borderSide: const BorderSide(
                        color: Colors.transparent,
                        width: 1.5,
                      ),
                      borderRadius: BorderRadius.circular(40.r),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: const BorderSide(
                        color: Colors.transparent,
                        width: 2.0,
                      ),
                      borderRadius: BorderRadius.circular(40.r),
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(40.r),
                    ),
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: 16.w,
                      vertical: 10.h,
                    ),
                  ),
                ),
              ),

              _messageController.text.trim().isEmpty
                  ? Row(
                    children: [
                      SvgPicture.asset(Assets.icons.attachIcon, width: 27.w),
                      UIHelper.horizontalSpace(18.w),
                      SvgPicture.asset(Assets.icons.voiceIcon, width: 27.w),
                    ],
                  )
                  : GestureDetector(
                    onTap: () async {
                      sendMessage(
                        _messageController.text.toString(),
                        widget.id,
                      );
                    },
                    child: SvgPicture.asset(Assets.icons.frame, width: 24.w),
                  ),
            ],
          ),
        ),
      ),
    );
  }

  ZegoSendCallInvitationButton actionButton() {
    return ZegoSendCallInvitationButton(
      isVideoCall: true,
      //You need to use the resourceID that you created in the subsequent steps.
      //Please continue reading this document.
      resourceID: "lorenzobook",
      invitees: [ZegoUIKitUser(id: widget.id.toString(), name: widget.name)],
    );
  }

  void sendMessage(String message, int id) async {
    await sendMessageRx.sendMessage(message: message, id: id).then((success) {
      if (success) {
        _messageController.clear();
        getChatListRx.getChatList();
      }
    });
  }

  void _showMyBottomSheet(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (BuildContext context) {
        return SizedBox(height: 330.h, child: CustomBottomSheetWidget());
      },
    );
  }
}

class CustomBottomSheetWidget extends StatefulWidget {
  const CustomBottomSheetWidget({super.key});

  @override
  State<CustomBottomSheetWidget> createState() =>
      _CustomBottomSheetWidgetState();
}

class _CustomBottomSheetWidgetState extends State<CustomBottomSheetWidget> {
  final double _kItemExtent = 32.0;
  final List<String> _fruitNames = <String>[
    '15 minutes',
    '1 hour',
    '8 hours',
    '24 hours',
    'Forever',
  ];
  int _selectedFruit = 0;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          UIHelper.verticalSpace(12.h),
          Center(
            child: Container(
              height: 4,
              width: 86,
              decoration: BoxDecoration(
                color: Colors.grey[700],
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          UIHelper.verticalSpace(22.h),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Text(
              "Mute notification for...",
              style: TextFontStyle.headline14w700c454545FFPoppins,
            ),
          ),
          SizedBox(height: 20),
          SizedBox(
            height: 200,
            child: CupertinoPicker(
              magnification: 1.22,
              squeeze: 1.2,
              useMagnifier: true,
              itemExtent: _kItemExtent,
              scrollController: FixedExtentScrollController(
                initialItem: _selectedFruit,
              ),
              onSelectedItemChanged: (int selectedItem) {
                setState(() {
                  _selectedFruit = selectedItem;
                });
              },
              children: List<Widget>.generate(_fruitNames.length, (int index) {
                return Center(child: Text(_fruitNames[index]));
              }),
            ),
          ),
          UIHelper.verticalSpace(30.h),
          Container(
            width: double.infinity,
            padding: EdgeInsets.symmetric(vertical: 12.h),
            decoration: BoxDecoration(color: AppColors.c60C255),
            child: Center(
              child: Text(
                "Continue",
                style: TextFontStyle.headline14w700c454545FFPoppins.copyWith(
                  color: AppColors.cFFFFFF,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class ContactPopupMenu extends StatelessWidget {
  final void Function(String)? onSelected;

  const ContactPopupMenu({super.key, this.onSelected});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 25.h,
      width: 25.w,
      child: Center(
        child: PopupMenuButton<String>(
          iconColor: AppColors.c454545,
          color: AppColors.cFFFFFF,
          padding: EdgeInsets.zero,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16.r),
          ),
          onSelected: onSelected,
          itemBuilder:
              (context) => [
                _popupItem('mute', Assets.icons.mute, 'Mute'),
                _popupItem('search', Assets.icons.search, 'Search'),
                _popupItem(
                  'clear',
                  Assets.icons.removeHistory,
                  'Clear History',
                ),
                _popupItem('delete', Assets.icons.delete, 'Delete and Leave'),
              ],
        ),
      ),
    );
  }

  PopupMenuItem<String> _popupItem(
    String value,/*  */zzzzzz
    String iconPath,
    String label,
  ) {
    return PopupMenuItem<String>(
      value: value,
      child: Row(
        children: [
          SvgPicture.asset(iconPath, width: 20),
          UIHelper.horizontalSpace(12.w),
          Text(
            label,
            style: TextFontStyle.headline12w400cA9A9A9Poppins.copyWith(
              color: AppColors.c454545,
            ),
          ),
        ],
      ),
    );
  }
} */