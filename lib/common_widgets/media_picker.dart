import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:provider/provider.dart';

import '../constants/text_font_style.dart';
import '../provider/edit_profile_providr.dart';

class EditPhotoTileWidget extends StatelessWidget {
  EditPhotoTileWidget({super.key});

  final List<Map<String, dynamic>> data = [
    {'title': 'Camera', 'icon': Icons.camera},
    {'title': 'Gallery', 'icon': Icons.photo_library},
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      separatorBuilder: (context, index) {
        return Divider(thickness: 1);
      },
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      itemCount: data.length,
      itemBuilder: (_, index) {
        final item = data[index];
        return Padding(
          padding: EdgeInsets.symmetric(vertical: 15.h, horizontal: 15.w),
          child: GestureDetector(
            onTap: () {
              final provider = Provider.of<EditProfileProvider>(
                context,
                listen: false,
              );
              if (index == 0) {
                provider.openCamera();
              }
              if (index == 1) {
                provider.opengallery();
              }
            },
            child: Row(
              spacing: 20.w,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Icon(item['icon'], size: 24.sp),
                Text(
                  item['title'],
                  style: TextFontStyle.textStyle16c000000Inter700,
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
