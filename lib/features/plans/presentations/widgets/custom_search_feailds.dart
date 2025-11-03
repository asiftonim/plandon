import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomSearchTextField extends StatelessWidget {
  final TextEditingController? controller;
  final String? hintText;
  final Widget? prefixIcon;
  final double? prefixIconSize;
  final Widget? suffixIcon;
  final double? suffixIconSize;
  final bool obscureText;
  final TextInputType? keyboardType;
  final int? maxLength;
  final Function(String)? onChanged;

  const CustomSearchTextField({
    super.key,
    this.controller,
    this.hintText,
    this.prefixIcon,
    this.prefixIconSize,
    this.suffixIcon,
    this.suffixIconSize,
    this.obscureText = false,
    this.keyboardType,
    this.maxLength,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 0),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(99.r),
        border: Border.all(width: 1.5.w,
            color: Colors.grey.withValues(alpha: 0.4)),
      ),
      child: TextField(
        controller: controller,
        keyboardType: keyboardType,
        obscureText: obscureText,
        maxLength: maxLength,
        onChanged: onChanged,
        decoration: InputDecoration(
          border: InputBorder.none,
          hintText: hintText,
          hintStyle: TextStyle(
            color: Colors.grey, // hint color
            fontSize: 14.sp,       // font size
            fontWeight: FontWeight.w400, // weight
          ),
          contentPadding: EdgeInsets.symmetric(vertical: 10.h,), // hint & text padding
          prefixIcon: prefixIcon != null
              ? SizedBox(
            width: prefixIconSize ?? 24,
            height: prefixIconSize ?? 24,
            child: Center(child: prefixIcon),
          )
              : null,
          suffixIcon: suffixIcon != null
              ? SizedBox(
            width: suffixIconSize ?? 24,
            height: suffixIconSize ?? 24,
            child: Center(child: suffixIcon),
          )
              : null,
          counterText: "",
        ),

      ),
    );
  }
}
