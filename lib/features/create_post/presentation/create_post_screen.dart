import 'dart:developer';
import 'dart:io';

import 'package:collegepark50_app/common_widgets/custom_appbar.dart';
import 'package:collegepark50_app/common_widgets/custom_gradiant_button.dart';
import 'package:collegepark50_app/common_widgets/custom_text_form_field.dart';
import 'package:collegepark50_app/constants/app_constants.dart';
import 'package:collegepark50_app/constants/text_font_style.dart';
import 'package:collegepark50_app/features/create_post/widgets/video_player_widget.dart';
import 'package:collegepark50_app/gen/assets.gen.dart';
import 'package:collegepark50_app/helpers/all_routes.dart';
import 'package:collegepark50_app/helpers/di.dart';
import 'package:collegepark50_app/helpers/loading_helper.dart';
import 'package:collegepark50_app/helpers/navigation_service.dart';
import 'package:collegepark50_app/helpers/ui_helpers.dart';
import 'package:collegepark50_app/networks/api_acess.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import '../../../common_widgets/custom_cached_network_image.dart';
import '../../../provider/theme_provider.dart';

class CreatePostScreen extends StatefulWidget {
  final int bottomId;
  final bool isTitle;
  final String? content;
  final List<String>? mediaList;

  const CreatePostScreen({
    super.key,
    required this.bottomId,
    required this.isTitle,
    this.content,
    this.mediaList,
  });

  @override
  State<CreatePostScreen> createState() => _CreatePostScreenState();
}

class _CreatePostScreenState extends State<CreatePostScreen> {
  TextEditingController createPostController = TextEditingController();

  List<String> mediaPaths = []; // store only paths

  Future<void> multiImagePicker() async {
    final ImagePicker picker = ImagePicker();
    final List<XFile> images = await picker.pickMultiImage();

    if (images != null && images.isNotEmpty) {
      // Filter only jpg & png
      List<XFile> validImages =
          images.where((xfile) {
            String ext = xfile.path.toLowerCase();
            return ext.endsWith('.jpg') || ext.endsWith('.png');
          }).toList();

      // Show warning if invalid files are selected
      if (validImages.length != images.length) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Only JPG & PNG images are allowed")),
        );
      }

      setState(() {
        mediaPaths.addAll(validImages.map((xfile) => xfile.path));
      });
    }
  }

  Future<void> multiVideoPicker() async {
    final ImagePicker picker = ImagePicker();
    final List<XFile> videos = await picker.pickMultipleMedia();

    if (videos != null && videos.isNotEmpty) {
      // Filter only .mp4
      List<XFile> validVideos =
          videos.where((xfile) {
            String ext = xfile.path.toLowerCase();
            return ext.endsWith('.mp4');
          }).toList();

      // Show warning if invalid files are selected
      if (validVideos.length != videos.length) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Only MP4 videos are allowed")),
        );
      }

      setState(() {
        mediaPaths.addAll(validVideos.map((xfile) => xfile.path));
      });
    }
  }

  @override
  void initState() {
    super.initState();

    // initialize text field with content if editing
    createPostController.text = widget.content ?? "";

    // initialize media list if editing
    if (widget.mediaList != null) {
      mediaPaths = List<String>.from(widget.mediaList!);
    }
  }

  @override
  void dispose() {
    super.dispose();
    createPostController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    log(widget.content.toString());

    return Consumer<ThemeProvider>(
      builder: (context, provider, child) {
        return Scaffold(
          appBar: CustomAppBar(
            isDarkMode: provider.isDarkMode,
            centerTitle: false,
            automaticallyImplyLeading: widget.bottomId == 2 ? false : true,
            style: TextFontStyle.textStyle20c212B36PoppinsW600.copyWith(
              color:
                  provider.isDarkMode
                      ? const Color(0xFFFFFFFF)
                      : const Color(0xFF161C24),
            ),
            titleText: widget.isTitle ? 'Edit Post' : 'Create Post',
          ),

          body: SingleChildScrollView(
            child: Container(
              margin: EdgeInsets.symmetric(horizontal: 20.w),
              width: 1.sw,
              padding: EdgeInsets.all(16.sp),
              decoration: ShapeDecoration(
                color:
                    provider.isDarkMode
                        ? Colors.black
                        : const Color(0xFFF1F1F1),
                shape: RoundedRectangleBorder(
                  side: BorderSide(
                    width: 1.w,
                    color:
                        provider.isDarkMode
                            ? Color(0xFF474E57)
                            : const Color(0xFFDFE3E8),
                  ),
                  borderRadius: BorderRadius.circular(16.r),
                ),
              ),

              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    spacing: 10.w,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        spacing: 10.w,
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(99.r),
                            child: CustomCachedNetworkImage(
                              imageUrl:
                                  'https://cdn.pixabay.com/photo/2017/12/10/17/00/robot-3010309_640.jpg',
                              width: 38.w,
                              height: 38.h,
                              fit: BoxFit.cover,
                            ),
                          ),
                          Text(
                            "${appData.read(kKeyFirstName)} ${appData.read(kKeyLastName)}",
                            style: TextFontStyle.textStyle16c0C0C26Poppins600
                                .copyWith(
                                  color:
                                      provider.isDarkMode
                                          ? Colors.white
                                          : Color(0xFF212B36),
                                ),
                          ),
                        ],
                      ),

                      // Camera and Video Icons
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        spacing: 10.w,
                        children: [
                          // Camera Icon
                          InkWell(
                            onTap: () async {
                              // await loadGalleryImages();
                              multiImagePicker();
                            },
                            child: SvgPicture.asset(
                              Assets.icons.cameraIcon,
                              width: 20.w,
                              height: 20.h,
                            ),
                          ),

                          // Video Icon
                          InkWell(
                            onTap: () {
                              log(
                                "media ==============================>>>>> $mediaPaths",
                              );
                              multiVideoPicker();
                            },
                            child: SvgPicture.asset(
                              Assets.icons.videoIcon,
                              width: 20.w,
                              height: 20.h,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  UIHelper.verticalSpace(12.h),

                  Column(
                    children: [
                      CustomTextFormField(
                        isDarkMode: provider.isDarkMode,
                        filled: true,
                        hintText: "What's on your mind?",
                        controller: createPostController,
                        maxLines: 10,
                        border: OutlineInputBorder(borderSide: BorderSide.none),
                      ),

                      Wrap(
                        spacing: 10.w,
                        runSpacing: 10.h,
                        children:
                            mediaPaths.asMap().entries.map((entry) {
                              int index = entry.key;
                              String data = entry.value;

                              bool fileJPG = data.toLowerCase().endsWith(
                                '.jpg',
                              );
                              bool filePNG = data.toLowerCase().endsWith(
                                '.png',
                              );
                              bool fileJPEG = data.toLowerCase().endsWith(
                                '.jpeg',
                              );

                              return Stack(
                                children: [
                                  // Image or Video
                                  ClipRRect(
                                    borderRadius: BorderRadius.circular(8.r),
                                    child:
                                        fileJPG || filePNG || fileJPEG
                                            ? Image.file(
                                              File(data),
                                              width: 100.w,
                                              height: 100.h,
                                              fit: BoxFit.cover,
                                            )
                                            : SizedBox(
                                              width: 100.w,
                                              height: 100.h,
                                              child: VideoPlayerWidget(
                                                videoPath: data,
                                              ),
                                            ),
                                  ),

                                  // Cross Icon
                                  Positioned(
                                    top: 2.h,
                                    right: 2.w,
                                    child: InkWell(
                                      onTap: () {
                                        setState(() {
                                          mediaPaths.removeAt(index);
                                        });
                                      },
                                      child: Container(
                                        decoration: BoxDecoration(
                                          color: Colors.transparent,
                                          shape: BoxShape.circle,
                                        ),
                                        child: Icon(
                                          Icons.close,
                                          color: Colors.red,
                                          size: 20.sp,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              );
                            }).toList(),
                      ),
                    ],
                  ),

                  UIHelper.verticalSpace(16.h),

                  CustomGradiantButton(
                    buttonName: "Post",
                    onPressed: () {
                      final text = createPostController.text.trim();
                      final hasText = text.isNotEmpty;
                      final hasMedia = mediaPaths.isNotEmpty;

                      if (!hasText && !hasMedia) {
                        // Show a warning if both are empty
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text(
                              "Please write something or add media.",
                            ),
                          ),
                        );
                        return;
                      }

                      createPostRxObj
                          .createPostRx(
                            content: createPostController.text.toString(),
                            media: mediaPaths,
                          )
                          .waitingForFuture()
                          .then((sucess) {
                            if (sucess) {
                              // Home Screeen all Feed Tab Screen Data will Fetch When new data will Created.

                              userAllPostRxObj.userPostRx();

                              // and Back home Screen

                              if (widget.bottomId == 0) {
                                NavigationService.goBack;
                              } else {
                                NavigationService.navigateToReplacement(
                                  Routes.navigationScreen,
                                );
                              }
                            }
                          });
                    },
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
