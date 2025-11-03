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

class ResetPassword extends StatelessWidget {
  ResetPassword({super.key});
  final AuthController authController = Get.find<AuthController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        surfaceTintColor: Colors.transparent,
        backgroundColor: Colors.white,
        leading: GestureDetector(
          onTap: () {
            AppRouter.route.pop();
          },
          child: Icon(Icons.arrow_back),
        ),
        title: PrimaryText(
          text: "Reset Password",
          fontSize: 20.sp,
          fontWeight: FontWeight.w500,
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 40.h),
              PrimaryText(
                text: "Reset Password",
                fontSize: 20.sp,
                fontWeight: FontWeight.w600,
              ),
              SizedBox(height: 10.h),
              PrimaryText(
                text:
                    "Enter your email, we will send a verification code to your email",
                fontSize: 14.sp,
                fontWeight: FontWeight.w400,
              ),
              SizedBox(height: 24.h),
              CustomTextField(
                hintText: "Email",
                controller: authController.emailController,
                prefixIcon: Image(
                  image: AssetImage(IconPath.emailIcon),
                  height: 20.h,
                  width: 20.w,
                ),
              ),
              Spacer(),
              Obx(
                () => CustomButton(
                  text: "Send a code",
                  backgroundColor: AppColors.primary,
                  textColor: Colors.white,
                  isLoading: authController.resendOTPLoading.value.isLoading,
                  fontSize: 13.sp,
                  onTap: () {
                    authController.resendOTP(true, false);
                  },
                ),
              ),
              SizedBox(height: 40.h),
            ],
          ),
        ),
      ),
    );
  }
}
