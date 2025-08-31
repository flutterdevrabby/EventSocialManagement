/* import 'dart:developer';
import 'package:collegepark50_app/common_widgets/custom_text_form_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../constants/text_font_style.dart';
import '../../../../gen/assets.gen.dart';
import '../../../../gen/colors.gen.dart';
import '../../../../helpers/toast.dart';
import '../../../../helpers/ui_helpers.dart';




class CommentsScreen extends StatefulWidget {
  final int id;
  const CommentsScreen({super.key, required this.id});

  @override
  State<CommentsScreen> createState() => _CommentsScreenState();
}

class _CommentsScreenState extends State<CommentsScreen> {
  final _commentController = TextEditingController();
  final _commentFocusNode = FocusNode();

  int? _parentCommentId;
  String?
  _replyingToComment; // ✅ store the text of the comment being replied to

  @override
  void initState() {
  //  getCommentRx.getComment(postId: widget.id);
    super.initState();
  }

  @override
  void dispose() {
//    getCommentRx.clean();
    _commentController.dispose();
    _commentFocusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
       // foregroundColor: AppColors.cFFFFFF,
        title: Text(
          "Comments",
        //  style: TextFontStyle.headline18w400CFFFFFFkanit,
        ),
      ),
      body: InkWell(
        focusColor: Colors.transparent,
        hoverColor: Colors.transparent,
        splashColor: Colors.transparent,
        highlightColor: Colors.transparent,
        onTap: () {
          FocusScope.of(context).unfocus();
        },
        child: Column(
          children: [
            Expanded(
              child: StreamBuilder(
               stream: getCommentRx.commentStream,
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator());
                  } else if (snapshot.hasData) {
                 //   CommentsResponse response = snapshot.data;
                   return
                    
                     ListView.builder(
                      padding: EdgeInsets.symmetric(horizontal: 16.w),
                      shrinkWrap: true,
                      itemCount: response.data?.length ?? 0,
                      itemBuilder: (context, index) {
                        final data = response.data?[index];
                        return Container(
                          margin: EdgeInsets.only(bottom: 8.h),
                          child: Column(
                            children: [
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                /*   CustomNetworkImage(
                                    urls: data?.avatar ?? "",
                                    borderRadius: 999.r,
                                    height: 30.h,
                                    width: 30.w,
                                    userNoImage: Assets.images.userNoImage.path,
                                  ), */

                                  UIHelper.horizontalSpaceSmall,
                                  
                                  Expanded(
                                    child: Column(
                                      children: [
                                        Container(
                                          width: double.infinity,
                                          padding: EdgeInsets.symmetric(
                                            horizontal: 12.w,
                                            vertical: 8.h,
                                          ),
                                          decoration: BoxDecoration(
                                           // color: AppColors.c101010,
                                            borderRadius: BorderRadius.circular(
                                              12.r,
                                            ),
                                          ),
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Row(
                                                spacing: 12.w,
                                                children: [
                                                  Text(
                                                    data?.userName ?? "",
                                                   /*  style:
                                                        TextFontStyle
                                                            .headline14w500CFFFFFFrubik, */
                                                  ),
                                                  Text(
                                                    data?.createdAt ?? "",
                                                  /*   style:
                                                        TextFontStyle
                                                            .headline12w400CFFFFFFrubik, */
                                                  ),
                                                ],
                                              ),
                                              UIHelper.verticalSpace(4.h),
                                              Text(
                                                data?.comment ?? "N/A",
                                               /*  style:
                                                    TextFontStyle
                                                        .headline14w400CFFFFFFrubik, */
                                              ),
                                            ],
                                          ),
                                        ),
                                        UIHelper.verticalSpaceSmall,
                                        Row(
                                          children: [
                                            GestureDetector(
                                              onTap: () {
                                                log("Click ${data?.id}");
                                              },
                                              child: Text(
                                                "Like",
                                             /*    style:
                                                    TextFontStyle
                                                        .headline12w400CFFFFFFrubik, */
                                              ),
                                            ),
                                            UIHelper.horizontalSpace(26.w),
                                            GestureDetector(
                                              onTap: () {
                                                setState(() {
                                                  _parentCommentId = data?.id;
                                                  _replyingToComment =
                                                      data?.comment; // ✅ store comment text
                                                });
                                                _commentFocusNode
                                                    .requestFocus();
                                              },
                                              child: Text(
                                                "Reply",
                                              /*   style:
                                                    TextFontStyle
                                                        .headline12w400CFFFFFFrubik, */
                                              ),
                                            ),
                                            const Spacer(),
                                            UIHelper.horizontalSpace(10.w),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                              UIHelper.verticalSpaceSmall,
                              ListView.builder(
                                itemCount: data?.replies?.length,
                                physics: const NeverScrollableScrollPhysics(),
                                shrinkWrap: true,
                                padding: EdgeInsets.only(bottom: 12.h),
                                itemBuilder: (context, replyIndex) {
                                  final reply = data?.replies?[replyIndex];
                                  return Padding(
                                    padding: EdgeInsets.only(top: 8.h),
                                    child: Row(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        UIHelper.horizontalSpace(40.w),
                                       /*  CustomNetworkImage(
                                          urls: reply?.avatar ?? "",
                                          borderRadius: 999.r,
                                          height: 30.h,
                                          width: 30.w,
                                          userNoImage:
                                              Assets.images.userNoImage.path,
                                        ), */
                                        UIHelper.horizontalSpaceSmall,
                                        Expanded(
                                          child: Column(
                                            children: [
                                              Container(
                                                width: double.infinity,
                                                padding: EdgeInsets.symmetric(
                                                  horizontal: 12.w,
                                                  vertical: 8.h,
                                                ),
                                                decoration: BoxDecoration(
                                               //   color: AppColors.c121417,
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                        12.r,
                                                      ),
                                                ),
                                                child: Column(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    Row(
                                                      spacing: 12.w,
                                                      children: [
                                                        Text(
                                                          reply?.userName ?? "",
                                                         /*  style:
                                                              TextFontStyle
                                                                  .headline12w500CFFFFFFrubik, */
                                                        ),
                                                        Text(
                                                          reply?.createdAt ??
                                                              "",
                                                          /* style:
                                                              TextFontStyle
                                                                  .headline12w400CFFFFFFrubik, */
                                                        ),
                                                      ],
                                                    ),
                                                    UIHelper.verticalSpace(4.h),
                                                    Text(
                                                      reply?.comment ?? "",
                                                   /*    style:
                                                          TextFontStyle
                                                              .headline12w400CFFFFFFrubik, */
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  );
                                },
                              ),
                            ],
                          ),
                        );
                      },
                    );
                  } else {
                    return const SizedBox.shrink();
                  }
                },
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (_parentCommentId != null && _replyingToComment != null)
                    Container(
                      margin: EdgeInsets.only(bottom: 8.h),
                      padding: EdgeInsets.symmetric(
                        horizontal: 12.w,
                        vertical: 8.h,
                      ),
                      decoration: BoxDecoration(
                    //    color: AppColors.c101010,
                        borderRadius: BorderRadius.circular(8.r),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: Text(
                              "Replying to: $_replyingToComment",
                           //   style: TextFontStyle.headline12w400CFFFFFFrubik,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          GestureDetector(
                            onTap: () {
                              setState(() {
                                _parentCommentId = null;
                                _replyingToComment = null; // ✅ clear
                              });
                            },
                            child: Icon(
                              Icons.close,
                              color: Colors.white,
                              size: 18.sp,
                            ),
                          ),
                        ],
                      ),
                    ),
                  Row(
                    spacing: 12.w,
                    children: [
                      Expanded(
                        child: CustomTextFormField(
                          controller: _commentController,
                          focusNode: _commentFocusNode,
                          hintText: "Write your comment...",
                        
                          textInputAction: TextInputAction.done,
                          isDarkMode: false,
                        ),
                      ),
                      GestureDetector(
                        onTap: () {
                        /*   if (_commentController.text.isEmpty) {
                           /*  ToastUtil.showShortToast(
                              "Write your comment first",
                            ); */
                            return;
                          }
                          postCommentRx
                              .postComment(
                                postId: widget.id,
                                comment: _commentController.text.trim(),
                                parentId: _parentCommentId,
                              )
                              .then((success) {
                                if (success) {
                                  getCommentRx.getComment(postId: widget.id);
                                  _commentController.clear();
                                  setState(() {
                                    _parentCommentId = null;
                                    _replyingToComment = null;
                                  });
                                }
                              }); */
                        },
                        child: Container(
                          padding: EdgeInsets.all(12.sp),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(14.r),
                            color: AppColors.c0000FF,
                          ),
                          child: SvgPicture.asset(Assets.icons.search),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            UIHelper.verticalSpace(24.h),
          ],
        ),
      ),
    );
  }
} */