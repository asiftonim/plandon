import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../features/plans/presentations/widgets/custom_container_button.dart';
import '../../utils/constants/app_colors.dart';

class CustomDialogBox extends StatelessWidget {
  final String title;
  final String description;
  final Widget image;
  final VoidCallback onPressed;
  final String leftButtonText;
  final String rightButtonText;

  const CustomDialogBox({
    super.key,
    required this.title,
    required this.description,
    required this.image,
    required this.onPressed,
    this.leftButtonText = "No",
    this.rightButtonText = "Yes",
  });

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      elevation: 0,
      backgroundColor: Colors.transparent,
      child: _contentBox(context),
    );
  }

  Widget _contentBox(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black26,
            offset: const Offset(0, 5),
            blurRadius: 10.r,
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          image,
          SizedBox(height: 15.h),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: Text(title,
                textAlign: TextAlign.center,
                style:GoogleFonts.inter(
                  fontWeight: FontWeight.w400,
                  fontSize: 20.sp,

                )
            ),
          ),
          SizedBox(height: 15.h),
          Text(description,
              textAlign: TextAlign.center,
              style:GoogleFonts.inter(
                  fontWeight: FontWeight.w400,
                  fontSize: 12.sp,
                  color: AppColors.secondary
              )
          ),
          SizedBox(height: 20.h),
          Row(
            children: [
              Expanded(
                child: CustomContainerButton(
                  onTap: onPressed,
                  text: leftButtonText,
                  backgroundColor: AppColors.primary,
                  textColor: Colors.white,
                  borderColor: Colors.transparent,
                  borderWidth: 1,
                  borderRadius: 50.r,
                ),
              ),
              SizedBox(width: 20.w),
              Expanded(
                child: CustomContainerButton(
                  onTap: onPressed,
                  text: rightButtonText,
                  backgroundColor: Colors.white,
                  textColor: Colors.red,
                  borderColor: Colors.red,
                  borderWidth: 1,
                  borderRadius: 50.r,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

