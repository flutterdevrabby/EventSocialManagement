import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class GradientCheckboxWidget extends StatefulWidget {
  final bool value;
  final Function(bool) onChanged;

  const GradientCheckboxWidget({
    super.key,
    required this.value,
    required this.onChanged,
  });

  @override
  State<GradientCheckboxWidget> createState() => _GradientCheckboxWidgetState();
}

class _GradientCheckboxWidgetState extends State<GradientCheckboxWidget> {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        widget.onChanged(!widget.value);
      },
      child: Container(
        width: 22.w,
        height: 22.h,
        decoration: ShapeDecoration(
          gradient:
              widget.value
                  ? LinearGradient(
                    begin: Alignment(1.00, 1.22),
                    end: Alignment(-1.50, -0.24),
                    colors: [
                      const Color(0xFFF54550),
                      const Color(0xFFCD6AD2),
                      const Color(0xFF38B7FF),
                    ],
                  )
                  : LinearGradient(colors: [Colors.white, Colors.white]),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(6.r),
            side: BorderSide(
              color: Color(0xFFD1D5DB),
              width: widget.value ? 0.w : 2.w,
            ),
          ),
        ),

        child:
            widget.value
                ? Icon(Icons.check, color: Colors.white, size: 18.sp)
                : null,
      ),
    );
  }
}
