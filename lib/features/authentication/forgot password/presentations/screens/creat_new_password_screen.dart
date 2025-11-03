import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../../../core/common/widgets/custom_button.dart';
import '../../../../../core/common/widgets/custom_text_field.dart';
import '../../../../../core/common/widgets/primary_text.dart';
import '../../../../../core/utils/constants/app_colors.dart';
import '../../../../../core/utils/constants/icon_path.dart';
import '../../../../../routes/app_routes.dart';
import '../../../controller/auth_controller.dart';
import '../../../login/controllers/checkbox_controller.dart';

class CreatNewPasswordScreen extends StatelessWidget {
  CreatNewPasswordScreen({super.key});

  AuthController authController = Get.find<AuthController>();
  final CheckboxControllerlogin controller =
      Get.find<CheckboxControllerlogin>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        surfaceTintColor: Colors.transparent,
        backgroundColor: Colors.white,
        leading: GestureDetector(
          onTap: () {
            AppRouter.route.replaceNamed(RoutePath.forgotPasswordOtpScreen);
          },
          child: Icon(Icons.arrow_back),
        ),
        title: PrimaryText(
          text: "Create New Password",
          fontSize: 20.sp,
          fontWeight: FontWeight.w500,
        ),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.0.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 40.h),
            PrimaryText(
              text: "Create New Password",
              fontSize: 20.sp,
              fontWeight: FontWeight.w600,
            ),
            SizedBox(height: 10.h),
            PrimaryText(
              text:
                  "Your password must be different from previous used password",
              fontSize: 14.sp,
              fontWeight: FontWeight.w400,
            ),
            SizedBox(height: 32.h),
            Obx(
              () => CustomTextField(
                hintText: "Enter new password",
                controller: authController.newPassword,
                obscureText: controller.isPasswordVisible.value,
                prefixIcon: Image(
                  image: AssetImage(IconPath.passwordIcon),
                  height: 20.h,
                  width: 20.w,
                ),
                suffixIcon: GestureDetector(
                  onTap: () {
                    controller.isPasswordVisible.value =
                        !controller.isPasswordVisible.value;
                  },
                  child: controller.isPasswordVisible.value
                      ? Icon(Icons.visibility, size: 20.sp)
                      : Icon(Icons.visibility_off, size: 20.sp),
                ),
              ),
            ),
            SizedBox(height: 12.h),
            Obx(
              () => CustomTextField(
                hintText: "Enter new password",
                controller: authController.confirmPassword,
                obscureText: controller.isPasswordVisible.value,
                prefixIcon: Image(
                  image: AssetImage(IconPath.passwordIcon),
                  height: 20.h,
                  width: 20.w,
                ),
                suffixIcon: GestureDetector(
                  onTap: () {
                    controller.isPasswordVisible.value =
                        !controller.isPasswordVisible.value;
                  },
                  child: controller.isPasswordVisible.value
                      ? Icon(Icons.visibility, size: 20.sp)
                      : Icon(Icons.visibility_off, size: 20.sp),
                ),
              ),
            ),
            SizedBox(height: 32.h),
            Obx(
              () => CustomButton(
                isLoading: authController.changePasswordLoading.value.isLoading,
                text: "Reset Password",
                backgroundColor: AppColors.primary,
                textColor: Colors.white,
                fontSize: 16.sp,
                onTap: () {
                  authController.changePassword();
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
