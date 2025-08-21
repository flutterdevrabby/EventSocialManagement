import 'dart:io';

import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../common_widgets/gradiant_text_widget.dart';

class ChooseImageBorderWidget extends StatelessWidget {
  final GestureTapCallback onTap;
  final File? image;
  const ChooseImageBorderWidget({
    super.key,
    required this.onTap,
    required this.image,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        alignment: Alignment.center,
        height: 150.h,
        width: 1.sw,
        child: DottedBorder(
          borderType: BorderType.RRect,
          radius: Radius.circular(12),
          dashPattern: [8, 4],
          color: Colors.grey,
          strokeWidth: 1,
          child: Container(
            width: double.infinity,
            height: 150.h,
            alignment: Alignment.center,
            child:
                image != null
                    ? ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Image.file(
                        image!,
                        width: double.infinity,
                        height: double.infinity,
                        fit: BoxFit.cover,
                      ),
                    )
                    : Column(
                      mainAxisSize:
                          MainAxisSize.min, // Ensures Column wraps its children
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text(
                          'Choose a JPG, PNG, or GIF\nfile under 32 MB in Size',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Color(0xFF919EAB),
                            fontWeight: FontWeight.bold,
                            fontSize: 14.sp,
                          ),
                        ),
                        SizedBox(height: 8.h),
                        GradiantTextWidget(text: "Choose an Image"),
                      ],
                    ),
          ),
        ),
      ),
    );
  }
}
