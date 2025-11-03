import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';


import '../../../../core/common/widgets/primary_text.dart';
import '../../../../core/utils/constants/app_colors.dart';
import '../../../../core/utils/constants/app_texts.dart';
class PrivacyPolicyScreen extends StatelessWidget {
  const PrivacyPolicyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        surfaceTintColor: Colors.transparent,
        centerTitle: true,
        backgroundColor: Colors.white,
        title: PrimaryText(text: "Privacy Policy",
          fontWeight: FontWeight.w500,
          fontSize: 20.sp,
        ),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(vertical: 8.0.h,horizontal:20.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            PrimaryText(text: "Information We Collect",
              fontSize: 18.sp,
              fontWeight: FontWeight.w600,
            ),SizedBox(height: 10.h,),
           PrimaryText(text: AppText.privacyPolicy,
             color: AppColors.secondary,
           ),SizedBox(height: 10.h,),
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Icon(Icons.circle,size: 8,
                  color: AppColors.secondary,
                ),SizedBox(width: 8.w,),
                Expanded(child: PrimaryText(text:AppText.privacyPolicy1,color: AppColors.secondary,),)
              ],
            ),SizedBox(height: 10.h,),
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Icon(Icons.circle,size: 8,
                  color: AppColors.secondary,
                ),SizedBox(width: 8.w,),
                Expanded(child: PrimaryText(text:"Professional Information: Resume, work experience, education, skills, certifications, and job preferences.",color: AppColors.secondary,),)
              ],
            ),
            SizedBox(height: 10.h,),
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Icon(Icons.circle,size: 8,
                  color: AppColors.secondary,
                ),SizedBox(width: 8.w,),
                Expanded(child: PrimaryText(text:"Professional Information: Resume, work experience, education, skills, certifications, and job preferences.",color: AppColors.secondary,),)
              ],
            ),
            SizedBox(height: 10.h,),
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Icon(Icons.circle,size: 8,
                  color: AppColors.secondary,
                ),SizedBox(width: 8.w,),
                Expanded(child: PrimaryText(text:"Account Information: Username, password, profile picture, and other profile details.",color: AppColors.secondary,),)
              ],
            ),
            SizedBox(height: 10.h,),
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Icon(Icons.circle,size: 8,
                  color: AppColors.secondary,
                ),SizedBox(width: 8.w,),
                Expanded(child: PrimaryText(text:"Usage Data: Information about how you use our platform, including log data, IP address, device type, browser type, and activity logs.",color: AppColors.secondary,),)
              ],
            ),
            SizedBox(height: 10.h,),
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Icon(Icons.circle,size: 8,
                  color: AppColors.secondary,
                ),SizedBox(width: 8.w,),
                Expanded(child: PrimaryText(text:"Communication Data: Messages exchanged with employers or our support team.",color: AppColors.secondary,fontSize: 14.sp,),)
              ],
            ),SizedBox(height: 20,),
            PrimaryText(text: "Data Security",
              fontSize: 18.sp,
              fontWeight: FontWeight.w600,
            ),SizedBox(height: 10.h,),
            PrimaryText(text: "We implement appropriate technical and organizational measures to protect your information from unauthorized access, alteration, disclosure, or destruction",
              color: AppColors.secondary,
              fontSize: 14.sp,
            ),SizedBox(height: 20,),
            PrimaryText(text: "Data Security",
              fontSize: 18.sp,
              fontWeight: FontWeight.w600,
            ),

          ],
        ),
      ),
    );
  }
}
