import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'primary_text.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';

class CustomButton extends StatelessWidget {
  final String text;
  final double fontSize;
  final Color textColor;
  final Color backgroundColor;
  final double height;
  final double borderRadius;
  final bool isLoading;
  final VoidCallback? onTap;

  const CustomButton({
    super.key,
    required this.text,
    this.fontSize = 16,
    this.textColor = Colors.white,
    this.backgroundColor = Colors.blue,
    this.height = 50,
    this.isLoading = false,
    this.borderRadius = 8,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: MediaQuery.of(context).size.width,
        height: height.h,
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: BorderRadius.circular(borderRadius),
        ),
        child: Center(
          child: Padding(
            padding: EdgeInsets.symmetric(vertical: 5.0.h),
            child: isLoading
                ? SpinKitCircle(color: Colors.white)
                : PrimaryText(
                    text: text,
                    fontSize: fontSize.sp,
                    color: textColor,
                  ),
          ),
        ),
      ),
    );
  }
}
