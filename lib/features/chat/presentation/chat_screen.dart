import 'package:collegepark50_app/common_widgets/custom_cached_network_image.dart';
import 'package:collegepark50_app/common_widgets/custom_image_widget.dart';
import 'package:collegepark50_app/common_widgets/custom_text_form_field.dart';
import 'package:collegepark50_app/common_widgets/waiting_widget.dart';
import 'package:collegepark50_app/constants/text_font_style.dart';
import 'package:collegepark50_app/gen/assets.gen.dart';
import 'package:collegepark50_app/helpers/all_routes.dart';
import 'package:collegepark50_app/helpers/navigation_service.dart';
import 'package:collegepark50_app/helpers/ui_helpers.dart';
import 'package:collegepark50_app/provider/theme_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';
import '../../../networks/api_acess.dart';
import '../data/model/chat_list_response_model.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final TextEditingController _seachController = TextEditingController();

  @override
  void initState() {
    // Chat List APi Call
    chatListRxObj.chatListRx();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: SafeArea(
          child: Consumer<ThemeProvider>(
            builder: (context, provider, child) {
              return Column(
                children: [
                  // Image with active icon
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      //  CustomCachedNetworkImage(imageUrl: appData.read(kKeyAvatar)),
                      CustomImageWidget(
                        width: 38.w,
                        height: 38.h,
                        image: Assets.images.avatar.path,
                      ),

                      // Edit Icon
                      InkWell(
                        onTap: () {},
                        child: Container(
                          padding: EdgeInsets.all(6.sp),
                          decoration: ShapeDecoration(
                            color:
                                provider.isDarkMode
                                    ? const Color(0xFF212B36)
                                    : const Color(0xFFF4F6F8),
                            shape: RoundedRectangleBorder(
                              side: BorderSide(
                                width: 1.w,
                                color:
                                    provider.isDarkMode
                                        ? Colors.transparent
                                        : const Color(0xFF212B36),
                              ),
                              borderRadius: BorderRadius.circular(99.r),
                            ),
                          ),
                          child: SvgPicture.asset(
                            Assets.icons.editIcon,
                            width: 20.w,
                            height: 20.w,
                            fit: BoxFit.cover,
                            colorFilter: ColorFilter.mode(
                              provider.isDarkMode
                                  ? const Color(0xFFC4CDD5)
                                  : const Color(0xFF637381),
                              BlendMode.srcIn,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  UIHelper.verticalSpace(10.h),

                  // Search Field
                  CustomTextFormField(
                    isDarkMode: provider.isDarkMode,
                    controller: _seachController,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(99.r),
                      borderSide: BorderSide(color: Colors.grey),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(99.r),
                      borderSide: BorderSide(color: Colors.grey),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(99.r),
                      borderSide: BorderSide(color: Colors.blue),
                    ),
                    errorBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(99.r),
                      borderSide: BorderSide(color: Colors.red),
                    ),
                    hintText: "Share your Experience",
                    keyboardType: TextInputType.text,
                    prefixIcon: Assets.icons.search,
                  ),

                  UIHelper.verticalSpace(16.h),

                  StreamBuilder<ChatListResponseModel>(
                    stream: chatListRxObj.chatListRxStream,
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return WaitingWidget();
                      } else if (!snapshot.hasData ||
                          snapshot.data == null ||
                          snapshot.data!.data!.users!.isEmpty) {
                        return Center(child: Text("Chat User Not available"));
                      } else if (snapshot.hasData &&
                          snapshot.data!.data!.users!.isNotEmpty) {
                        // If data is available and users are not empty, build the chat list here
                        final users = snapshot.data!.data!.users!;

                        return ListView.builder(
                          itemCount: users.length,
                          shrinkWrap: true,
                          physics: NeverScrollableScrollPhysics(),
                          itemBuilder: (_, index) {
                            var user = users[index];
                            return InkWell(
                              onTap: () {
                                NavigationService.navigateToWithArgs(
                                  Routes.inboxScreen,
                                  {"users": user},
                                );
                              },
                              child: Container(
                                padding: EdgeInsets.symmetric(
                                  vertical: 10.h,
                                  horizontal: 10.w,
                                ),
                                child: Row(
                                  spacing: 10.w,
                                  children: [
                                    Stack(
                                      children: [
                                        ClipOval(
                                          child: CustomCachedNetworkImage(
                                            imageUrl: user.avatar ?? "",
                                            // image: Assets.images.avatar.path,
                                            width: 48.w,
                                            height: 48.h,
                                          ),
                                        ),

                                        // User Active Icon
                                        (user.isActive ?? false)
                                            ? Positioned(
                                              bottom: 2.h,
                                              right: 2.w,
                                              child: SvgPicture.asset(
                                                Assets.icons.activeIcon,
                                                width: 10.w,
                                                height: 10.h,
                                              ),
                                            )
                                            : SizedBox.shrink(),
                                      ],
                                    ),

                                    Expanded(
                                      child: Column(
                                        spacing: 5.h,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Row(
                                            spacing: 20.w,
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,

                                            children: [
                                              Flexible(
                                                flex: 2,
                                                child: Text(
                                                  user.fName ?? "",

                                                  style: TextFontStyle
                                                      .textStyle16c0C0C26Poppins600
                                                      .copyWith(
                                                        color:
                                                            provider.isDarkMode
                                                                ? const Color(
                                                                  0xFFDFE3E8,
                                                                )
                                                                : const Color(
                                                                  0xFF212B36,
                                                                ),
                                                        fontSize: 14.sp,
                                                      ),
                                                  maxLines: 1,
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                ),
                                              ),

                                              Flexible(
                                                flex: 1,
                                                child: Text(
                                                  maxLines: 1,
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                  user.lastChat?.humanizeDate ??
                                                      '',
                                                  style: TextFontStyle
                                                      .textStyle12c000000Poppins400
                                                      .copyWith(
                                                        color:
                                                            provider.isDarkMode
                                                                ? const Color(
                                                                  0xFFA7B0B9,
                                                                )
                                                                : const Color(
                                                                  0xFF919EAB,
                                                                ),
                                                      ),
                                                ),
                                              ),
                                            ],
                                          ),

                                          Row(
                                            spacing: 20.w,
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Flexible(
                                                flex: 2,
                                                child: Text(
                                                  user.lastChat?.shortText ??
                                                      "",
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                  style: TextFontStyle
                                                      .textStyle14c0C0C26Poppins400
                                                      .copyWith(
                                                        color:
                                                            provider.isDarkMode
                                                                ? const Color(
                                                                  0xFFA7B0B9,
                                                                )
                                                                : const Color(
                                                                  0xFF212B36,
                                                                ),
                                                      ),
                                                ),
                                              ),

                                              user.lastChat?.status == "unread"
                                                  ? Flexible(
                                                    flex: 1,
                                                    child: SvgPicture.asset(
                                                      Assets.icons.unseenIcon,
                                                      width: 10.w,
                                                      height: 10.h,
                                                    ),
                                                  )
                                                  : SizedBox.shrink(),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        );
                      } else {
                        return SizedBox.shrink();
                      }
                    },
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
