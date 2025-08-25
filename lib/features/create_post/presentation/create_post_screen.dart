import 'dart:developer';
import 'dart:io';

import 'package:collegepark50_app/common_widgets/custom_appbar.dart';
import 'package:collegepark50_app/common_widgets/custom_gradiant_button.dart';
import 'package:collegepark50_app/common_widgets/custom_text_form_field.dart';
import 'package:collegepark50_app/constants/app_constants.dart';
import 'package:collegepark50_app/constants/text_font_style.dart';
import 'package:collegepark50_app/gen/assets.gen.dart';
import 'package:collegepark50_app/helpers/di.dart';
import 'package:collegepark50_app/helpers/ui_helpers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:image_picker/image_picker.dart';
import 'package:photo_manager/photo_manager.dart';
import 'package:provider/provider.dart';

import '../../../common_widgets/custom_cached_network_image.dart';
import '../../../provider/theme_provider.dart';

class CreatePostScreen extends StatefulWidget {
  final int bottomId;
  final bool isTitle;

  const CreatePostScreen({
    super.key,
    required this.bottomId,
    required this.isTitle,
  });

  @override
  State<CreatePostScreen> createState() => _CreatePostScreenState();
}

class _CreatePostScreenState extends State<CreatePostScreen> {
  TextEditingController controller = TextEditingController();

  List<String> hashtags = [];

  List<String> extractHashtags(String text) {
    final RegExp hashtagRegExp = RegExp(r'#[^\s#]+');
    return hashtagRegExp
        .allMatches(text)
        .map((match) => match.group(0)!)
        .toList();
  }

  final List<AssetEntity> _selectedImages = []; // store selected images
  final List<AssetEntity> _allImages = []; // all gallery images

  //

  List<File> mediaList = [];

  Future<void> multiImagePicker() async {
    final ImagePicker picker = ImagePicker();
    final List<XFile> images = await picker.pickMultiImage();
    if (images != null) {
      mediaList.addAll(images.map((xfile) => File(xfile.path)));
    }

    // Pick multiple images and videos.
    //final List<XFile> medias = await picker.pickMultipleMedia();
  }

  Future<void> multiVideoPicker() async {
    final ImagePicker picker = ImagePicker();
    final List<XFile> medias = await picker.pickMultipleMedia();
    if (medias != null) {
      mediaList.addAll(medias.map((xfile) => File(xfile.path)));
    }

    // Pick multiple images and videos.
    //final List<XFile> medias = await picker.pickMultipleMedia();
  }

  @override
  Widget build(BuildContext context) {
    log(mediaList.length.toString());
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

          body: Container(
            margin: EdgeInsets.symmetric(horizontal: 20.w),
            width: 1.sw,
            padding: EdgeInsets.all(16.sp),
            decoration: ShapeDecoration(
              color:
                  provider.isDarkMode ? Colors.black : const Color(0xFFF1F1F1),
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

                          /* Image.asset(
                            Assets.images.avatar.path,
                            width: 38.w,
                            height: 38.h,
                            fit: BoxFit.cover,
                          ), */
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
                CustomTextFormField(
                  isDarkMode: provider.isDarkMode,
                  filled: true,
                  hintText: "What's on your mind?",
                  controller: controller,
                  maxLines: 10,
                  onChanged: (String text) {
                    setState(() {
                      hashtags = extractHashtags(text);

                      //   log(hashtags.length);
                    });
                  },
                  border: OutlineInputBorder(borderSide: BorderSide.none),
                ),

                UIHelper.verticalSpace(16.h),

                CustomGradiantButton(
                  buttonName: "Post",
                  onPressed: () {
                    hashtags.map((e) => Text(e)).toList();
                    //  NavigationService.goBack;
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Future<void> loadGalleryImages() async {
    final PermissionState ps = await PhotoManager.requestPermissionExtend();

    if (!ps.isAuth) {
      // Permission denied → show alert
      showDialog(
        context: context,
        builder:
            (_) => AlertDialog(
              title: Text("Permission Required"),
              content: Text(
                "This app needs access to your photos. Please grant permission from settings.",
              ),
              actions: [
                TextButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child: Text("Cancel"),
                ),
                TextButton(
                  onPressed: () {
                    PhotoManager.openSetting(); // Open app settings
                    Navigator.pop(context);
                  },
                  child: Text("Open Settings"),
                ),
              ],
            ),
      );
      return; // Stop further execution
    }

    /*   // Permission granted → continue loading images
    List<AssetPathEntity> albums = await PhotoManager.getAssetPathList(
      type: RequestType.image,
      onlyAll: true,
    );

    if (albums.isNotEmpty) {
      List<AssetEntity> images = await albums[0].getAssetListPaged(
        page: 0,
        size: 1000,
      );
      setState(() {
        _allImages = images;
      });
    } */
  }
}
