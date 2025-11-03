import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';


import '../../../../../core/common/widgets/primary_text.dart';
import '../../../../../core/utils/constants/app_colors.dart';
import '../../../presentations/widgets/custom_container_button.dart';

class MyplanDialogBox extends StatelessWidget {
  final String title;
  final String subTitle;
  final String description;
  final Widget image;
  final String firstButtonText;
  final String secondButtonText;
  final VoidCallback onFirstPressed;
  final VoidCallback onSecondPressed;

  const MyplanDialogBox({
    super.key,
    required this.title,
    required this.subTitle,
    required this.description,
    required this.image,
    required this.firstButtonText,
    required this.secondButtonText,
    required this.onFirstPressed,
    required this.onSecondPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      elevation: 0,
      backgroundColor: Colors.transparent,
      child: contentBox(context),
    );
  }

  Widget contentBox(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: const [
          BoxShadow(
            color: Colors.black26,
            offset: Offset(0, 5),
            blurRadius: 10,
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(height: 15.h),
          image,
          SizedBox(height: 15.h),
          PrimaryText(
            fontSize: 20.sp,
            fontWeight: FontWeight.w400,
            text: title,
          ),
          SizedBox(height: 20.h),
          GestureDetector(
            onTap: onFirstPressed,
            child: CustomContainerButton(
              text: "Tell everyone",
              backgroundColor: AppColors.primary,
              textColor: Colors.white,
              borderColor: Colors.transparent,
              borderWidth: 1,
              borderRadius: 50,
            ),
          ),
          SizedBox(height: 5.h),
          PrimaryText(
            color: AppColors.textSecondary,
            fontSize: 12.sp,
            fontWeight: FontWeight.w400,
            text: subTitle,
          ),
          SizedBox(height: 20.h),
          GestureDetector(
            onTap: onSecondPressed,
            child: CustomContainerButton(
              text: "Keep it private",
              backgroundColor: Colors.white,
              textColor: AppColors.primary,
              borderColor: AppColors.primary,
              borderWidth: 1,
              borderRadius: 50,
            ),
          ),
          SizedBox(height: 10.h),
          Text(
            description,
            textAlign: TextAlign.center,
            style: GoogleFonts.inter(
              fontWeight: FontWeight.w400,
              fontSize: 12.sp,
              color: AppColors.secondary,
            ),
          ),
        ],
      ),
    );
  }
}
