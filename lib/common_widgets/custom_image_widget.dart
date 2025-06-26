import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomImageWidget extends StatelessWidget {
  final String image;
  final double? width;
  final double? height;
  final double? radius;
  final BoxFit? fit;
  const CustomImageWidget({
    super.key,
    this.fit,
    this.height,
    required this.image,
    this.width,
    this.radius,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(radius?.r ?? 99.r),
      child: Image.asset(
        image,
        width: width ?? 64.w,
        height: height ?? 64.h,
        fit: fit ?? BoxFit.cover,
      ),
    );
  }
}
