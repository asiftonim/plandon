import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/common/widgets/custom_button.dart';
import '../../../../core/common/widgets/custom_text_field.dart';
import '../../../../core/utils/constants/app_colors.dart';
import '../../../../core/utils/constants/icon_path.dart';

class ReportMistackDialogBox extends StatelessWidget {
  final TextEditingController controller;
  final String title;
  final String imageUrl;
  final String buttonText;
  final Function(String) onSubmit;

  const ReportMistackDialogBox({
    super.key,
    required this.controller,
    required this.title,
    required this.imageUrl,
    required this.buttonText,
    required this.onSubmit,
  });

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16)),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Image
            CircleAvatar( radius: 20, backgroundImage:AssetImage(IconPath.reportIcon),),
            SizedBox(height: 10),
            // Text
            Text(
              title,
              style: TextStyle(fontSize: 16),
            ),
            SizedBox(height: 10),
            // RichText
            RichText(
              textAlign: TextAlign.center,
              text: TextSpan(
                text: 'Please review our',
                style: TextStyle(color: Colors.black),
                children: [
                  TextSpan(
                      text: ' Community Guidelines',
                      style: TextStyle(
                          color:AppColors.primary)),
                  TextSpan(
                      text: ' before submitting your note.',
                      style: TextStyle(
                          color:Colors.black)),
                ],
              ),
            ),
            SizedBox(height: 10),
            // TextField
            CustomTextField(
              hintText: "Explain why you believe this caution was a mistake…",
              controller: controller,
              fillColor:AppColors.cardBackground,
              maxLines: 4,
            ),
            SizedBox(height: 20.h),
           CustomButton(
             backgroundColor: AppColors.primary,
             fontSize: 14.sp,
             height: 28.h,
             borderRadius: 100.r,
             onTap:
              () {
                onSubmit(controller.text);
                Navigator.of(context).pop();
              },
              text:(buttonText) ,
            ),
          ],
        ),
      ),
    );
  }
}
