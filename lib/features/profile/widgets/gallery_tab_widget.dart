import 'package:collegepark50_app/common_widgets/custom_cached_network_image.dart';
import 'package:collegepark50_app/helpers/all_routes.dart';
import 'package:collegepark50_app/helpers/navigation_service.dart';
import 'package:collegepark50_app/helpers/ui_helpers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../data/model/gallery_response_model.dart';

class GalleryTabWidget extends StatelessWidget {
  final bool isDarkMode;
  final List<Images>? images;

  const GalleryTabWidget({
    super.key,
    required this.isDarkMode,
    required this.images,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Grid Photo
        GridView.builder(
          itemCount: images?.length,
          shrinkWrap: true,
          physics: NeverScrollableScrollPhysics(),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 8.w,
            crossAxisSpacing: 8.h,
          ),
          itemBuilder: (_, index) {
            var data = images?[index];

            List<String> imagePaths =
                images?.map((img) => img.imagePath ?? "").toList() ?? [];

            return GestureDetector(
              onTap: () {
                Map<String, dynamic> data = {
                  "imageList": imagePaths,
                  "initialIndex": index,
                };
                NavigationService.navigateToWithArgs(
                  Routes.fullScreenGallery,
                  data,
                );
              },
              child: ClipRRect(
                borderRadius: BorderRadius.circular(4.r),
                child: CustomCachedNetworkImage(
                  imageUrl: data?.imagePath ?? '',
                ),
              ),
            );
          },
        ),

        UIHelper.verticalSpaceSemiLarge,
      ],
    );
  }
}
