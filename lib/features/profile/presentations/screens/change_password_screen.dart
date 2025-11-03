import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../../core/common/widgets/custom_button.dart';
import '../../../../core/common/widgets/custom_text_field.dart';
import '../../../../core/common/widgets/primary_text.dart';
import '../../../../core/utils/constants/app_colors.dart';
import '../../controllers/profile_controller.dart';

class ChangePasswordScreen extends StatelessWidget {
  ChangePasswordScreen({super.key});
  final ProfileController profileController = Get.find<ProfileController>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        surfaceTintColor: Colors.transparent,
        centerTitle: true,
        backgroundColor: Colors.white,
        title: PrimaryText(
          text: "Change password",
          fontSize: 20.sp,
          fontWeight: FontWeight.w500,
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            PrimaryText(
              text: "Old Password",
              fontWeight: FontWeight.w400,
              fontSize: 16.sp,
            ),
            SizedBox(height: 12.h),
            CustomTextField(
              focusBorderColor: AppColors.primary,
              hintText: "   .......",
              controller: profileController.oldPassword,
            ),
            SizedBox(height: 16.h),
            PrimaryText(
              text: "New Password",
              fontWeight: FontWeight.w400,
              fontSize: 16.sp,
            ),
            SizedBox(height: 12.h),
            CustomTextField(
              focusBorderColor: AppColors.primary,
              hintText: "   .......",
              controller: profileController.newPassword,
            ),
            SizedBox(height: 16.h),
            PrimaryText(
              text: "Retype New Password",
              fontWeight: FontWeight.w400,
              fontSize: 16.sp,
            ),
            SizedBox(height: 12.h),
            CustomTextField(
              focusBorderColor: AppColors.primary,
              hintText: "   .......",
              controller: profileController.retypeNewPassword,
            ),
            Spacer(),
            Obx(
              () => CustomButton(
                borderRadius: 100,
                text: "Save changes",
                fontSize: 16.sp,
                isLoading:
                    profileController.changePasswordLoading.value.isLoading,
                textColor: Colors.white,
                backgroundColor: AppColors.primary,
                onTap: () {
                  profileController.changePassword();
                  // GoRouter.of(context).pop();
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
