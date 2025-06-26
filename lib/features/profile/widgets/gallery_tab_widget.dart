import 'package:collegepark50_app/gen/assets.gen.dart';
import 'package:collegepark50_app/helpers/all_routes.dart';
import 'package:collegepark50_app/helpers/navigation_service.dart';
import 'package:collegepark50_app/helpers/ui_helpers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class GalleryTabWidget extends StatefulWidget {
  const GalleryTabWidget({super.key});

  @override
  State<GalleryTabWidget> createState() => _GalleryTabWidgetState();
}

class _GalleryTabWidgetState extends State<GalleryTabWidget> {
  final List<String> imagePaths = List.generate(
    10,
    (_) => Assets.images.feed1.path,
  );

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Grid Photo
        GridView.builder(
          itemCount: imagePaths.length,
          shrinkWrap: true,
          physics: NeverScrollableScrollPhysics(),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 8.w,
            crossAxisSpacing: 8.h,
          ),
          itemBuilder: (_, index) {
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
                child: Image.asset(imagePaths[index], fit: BoxFit.cover),
              ),
            );
          },
        ),

        UIHelper.verticalSpaceSemiLarge,
      ],
    );
  }
}
