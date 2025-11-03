import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';

import '../../../../core/common/widgets/primary_text.dart';


class CustomContainerButton extends StatelessWidget {
  final String text;
  final Color backgroundColor;
  final Color textColor;
  final double fontSize;
  final FontWeight fontWeight;
  final Color borderColor;
  final double borderWidth;
  final double borderRadius;
  final EdgeInsetsGeometry? padding;
  final VoidCallback? onTap;
  final double? width;
  final double? height;
  final bool isLoading;

  const CustomContainerButton({
    super.key,
    required this.text,
    this.backgroundColor = Colors.blue,
    this.textColor = Colors.white,
    this.fontSize = 14,
    this.fontWeight = FontWeight.w500,
    this.borderColor = Colors.transparent,
    this.borderWidth = 1,
    this.borderRadius = 100,
    this.isLoading = false,
    this.padding,
    this.onTap,
    this.width, // <-- added
    this.height, // <-- added
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: width, // <-- apply here
        height: height, // <-- apply here
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: BorderRadius.circular(borderRadius),
          border: Border.all(color: borderColor, width: borderWidth),
        ),
        child: Center(
          child: Padding(
            padding: EdgeInsets.symmetric(vertical: 9.0.h),
            child: isLoading
                ? SpinKitCircle(color: Colors.white)
                : PrimaryText(
                    text: text,
                    color: textColor,
                    fontSize: fontSize.sp,
                    fontWeight: fontWeight,
                  ),
          ),
        ),
      ),
    );
  }
}
