import 'dart:async';
import 'dart:convert';
import 'dart:developer';

import 'package:collegepark50_app/common_widgets/custom_appbar.dart';
import 'package:collegepark50_app/common_widgets/custom_cached_network_image.dart';
import 'package:collegepark50_app/common_widgets/custom_text_form_field.dart';
import 'package:collegepark50_app/common_widgets/waiting_widget.dart';
import 'package:collegepark50_app/constants/app_constants.dart';
import 'package:collegepark50_app/constants/text_font_style.dart';
import 'package:collegepark50_app/gen/assets.gen.dart';
import 'package:collegepark50_app/helpers/ui_helpers.dart';
import 'package:collegepark50_app/provider/theme_provider.dart';
import 'package:dart_pusher_channels/dart_pusher_channels.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';
import '../../../helpers/di.dart';
import '../../../networks/api_acess.dart';
import '../../chat/data/model/chat_list_response_model.dart';
import '../data/model/chat_conversion_response_model.dart';
import '../widgets/receiver_widget.dart';
import '../widgets/sender_widget.dart';

class InboxScreen extends StatefulWidget {
  final User users;

  const InboxScreen({super.key, required this.users});

  @override
  State<InboxScreen> createState() => _InboxScreenState();
}

class _InboxScreenState extends State<InboxScreen> {
  String selectedValue = 'Unfriend'; // Selected option

  final TextEditingController _inputController = TextEditingController();

  // Start
  PusherChannelsClient? client;
  StreamSubscription? connectionSubs;
  StreamSubscription<ChannelReadEvent>? somePrivateChannelEventSubs;
  late final String userToken;
  List<Chat> cList = [];

  @override
  void initState() {
    super.initState();

    // Listen to the changes in the TextEditingController
    _inputController.addListener(_onTextChanged);

    userToken = appData.read(kKeyAccessToken);

    log("Token =======================>>> $userToken");

    connect();

    // Chat Conversion Api Call
    chatConversionRxObj.chatConversionRx(userId: widget.users.id!);
  }

  // Trigger rebuild when text changes
  void _onTextChanged() {
    setState(() {});
  }

  @override
  void dispose() {
    _inputController.removeListener(_onTextChanged);
    _inputController.dispose();
    //
    connectionSubs?.cancel();
    somePrivateChannelEventSubs?.cancel();
    client?.disconnect();
    cList.clear();
    super.dispose();
  }

  void connect() async {
    const hostOptions = PusherChannelsOptions.fromHost(
      scheme: 'wss',
      host: 'culturecloset.site',
      key: '5bcus2pmxhiwlo28uzz3',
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

    log("User id =====> ${widget.users.id}");

    final myPrivateChannel = client!.privateChannel(
      "chat-room.${widget.users.id}",
      authorizationDelegate:
          EndpointAuthorizableChannelTokenAuthorizationDelegate.forPrivateChannel(
            authorizationEndpoint: Uri.parse(
              "https://collegepark.softvencefsd.xyz/api/broadcasting/auth",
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
          if (event == null) {
            log("No event data received");
            return;
          }
          final messageData = json.decode(event.data);
          log("Received data: $messageData");

          final newMessage = Chat(
            senderId: messageData['sender_id'],
            receiverId: messageData['receiver_id'],
            text: messageData['text'],
            sender: Receiver(
              id: messageData['sender']['id'],
              fName: messageData['sender']['first_name'],
              lName: messageData['sender']['last_name'],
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
    return Consumer<ThemeProvider>(
      builder: (context, provider, child) {
        return Scaffold(
          resizeToAvoidBottomInset: true,
          appBar: CustomAppBar(
            isDarkMode: provider.isDarkMode,
            title: Row(
              spacing: 10.w,
              children: [
                Stack(
                  children: [
                    ClipOval(
                      child: CustomCachedNetworkImage(
                        imageUrl: widget.users.avatar ?? "",
                        width: 30.w,
                        height: 30.h,
                      ),
                    ),

                    Positioned(
                      bottom: 2.h,
                      right: 2.w,
                      child: SvgPicture.asset(
                        Assets.icons.activeIcon,
                        width: 10.w,
                        height: 10.h,
                      ),
                    ),
                  ],
                ),

                //
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.users.fName ?? "",
                      style: TextFontStyle.textStyle16c0C0C26Poppins600
                          .copyWith(
                            color:
                                provider.isDarkMode
                                    ? Colors.white
                                    : const Color(0xFF161C24),
                            fontSize: 14.sp,
                          ),
                    ),
                    Text(
                      (widget.users.isActive ?? false) ? 'Active Now' : "",
                      style: TextFontStyle.textStyle16c0C0C26Poppins600
                          .copyWith(
                            fontSize: 10.sp,
                            color:
                                provider.isDarkMode
                                    ? const Color(0xFF637381)
                                    : const Color(0xFF919EAB),
                          ),
                    ),
                  ],
                ),
              ],
            ),
            automaticallyImplyLeading: true,
            centerTitle: false,
            actions: [
              PopupMenuButton<String>(
                padding: EdgeInsets.zero,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12.r),
                ),
                color: Colors.white,
                onSelected: (value) {
                  setState(() {
                    selectedValue = value;
                  });
                },
                itemBuilder:
                    (BuildContext context) => [
                      _buildMenuItem('Unfriend', selectedValue == 'Unfriend'),
                      _buildMenuItem(
                        'Block User',
                        selectedValue == 'Block User',
                      ),
                      _buildMenuItem('Report', selectedValue == 'Report'),
                    ],
                icon: const Icon(Icons.more_vert),
              ),
            ],
          ),

          body: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  physics: BouncingScrollPhysics(),
                  padding: EdgeInsets.symmetric(horizontal: 20.w),
                  child: StreamBuilder<ChatConversionResponseModel>(
                    stream: chatConversionRxObj.chatConversionRxStream,
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return WaitingWidget();
                      } else if (!snapshot.hasData) {
                        return Text("Chat not availble");
                      } else if (snapshot.hasData) {
                        ChatConversionResponseModel? conversionModel =
                            snapshot.data;

                        if (cList.isEmpty) {
                          cList = List.from(
                            conversionModel!.data!.chat!.reversed,
                          );
                        }

                        return ListView.builder(
                          itemCount: cList.length,
                          physics: NeverScrollableScrollPhysics(),
                          shrinkWrap: true,
                          padding: EdgeInsets.zero,
                          itemBuilder: (_, index) {
                            final data = cList[index];

                            log("Length => ${cList.length.toString()}");

                            log(
                              "senderId:===================>>>>>>>>>>>>>>> ${data.senderId} || receiverId :===================>>>>>>>>>>>>>>> ${data.receiverId} ",
                            );

                            return data.senderId == data.receiverId
                                ? SenderWidget(
                                  isDarkMode: provider.isDarkMode,
                                  time: data.humanizeDate ?? "",
                                  message: data.text ?? "",
                                )
                                : ReceiverWidget(
                                  isDarkMode: provider.isDarkMode,
                                  image: data.receiver?.avatar ?? "",
                                  time: data.humanizeDate ?? "",
                                  message: data.text ?? "",
                                );
                          },
                        );
                      } else {
                        return SizedBox.shrink();
                      }
                    },
                  ),
                ),
              ),

              // Message Input Field
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 30.h),
                child: CustomTextFormField(
                  isDarkMode: provider.isDarkMode,
                  hintText: "Type a message",
                  controller: _inputController,
                  hintStyle: TextFontStyle.textStyle11c94969Poppins400.copyWith(
                    color:
                        provider.isDarkMode
                            ? const Color(0xFF637381)
                            : const Color(0xFF161C24),
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w500,
                  ),

                  suffixIcon: Padding(
                    padding: EdgeInsets.all(8.0.sp),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        SvgPicture.asset(
                          Assets.icons.gallery,
                          width: 25.w,
                          height: 25.h,
                        ),

                        UIHelper.horizontalSpace(8.w),

                        _inputController.text.isEmpty
                            ? SizedBox.shrink()
                            : InkWell(
                              onTap: () async {
                                await sendMessageRxObj
                                    .sendMessageRx(
                                      userId: widget.users.id!,
                                      text: _inputController.text.toString(),
                                    )
                                    .then((success) {
                                      if (success) {
                                        _inputController.clear();
                                        // Chat List APi Call
                                        chatListRxObj.chatListRx();
                                      }
                                    });
                              },
                              child: SvgPicture.asset(
                                Assets.icons.sendd,
                                width: 25.w,
                                height: 25.h,
                              ),
                            ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

PopupMenuItem<String> _buildMenuItem(String text, bool isSelected) {
  return PopupMenuItem<String>(
    value: text,
    padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
    child: Container(
      decoration:
          isSelected
              ? BoxDecoration(
                color: const Color(0xFFF5F6F8),
                borderRadius: BorderRadius.circular(8.r),
              )
              : null,
      padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            text,
            style: TextFontStyle.textStyle14c000000Poppins500.copyWith(
              color: const Color(0xFF212B36),
            ),
          ),
          if (isSelected)
            Icon(Icons.check, color: Color(0xFF2DB6A3), size: 18.sp),
        ],
      ),
    ),
  );
}
