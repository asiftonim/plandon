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
import '../../controllers/checkbox_controller.dart';

class LogingScreen extends StatelessWidget {
  LogingScreen({super.key});
  final AuthController authControllr = Get.find<AuthController>();
  final CheckboxControllerlogin controller = Get.find<CheckboxControllerlogin>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.0.w),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  PrimaryText(
                    text: "Welcome back",
                    fontWeight: FontWeight.w500,
                    fontSize: 20.sp,
                  ),
                  SizedBox(height: 10.h),
                  PrimaryText(
                    text: "The smarter way to plan… and unplan.",
                    fontWeight: FontWeight.w400,
                    fontSize: 14.sp,
                  ),
                  SizedBox(height: 24.h),
                  Row(
                    children: [
                      PrimaryText(
                        text: "Email",
                        fontWeight: FontWeight.w400,
                        fontSize: 14.sp,
                      ),
                    ],
                  ),
                  SizedBox(height: 8.h),
                  CustomTextField(
                    hintText: "yourmail@gmail.com",
                    controller: authControllr.emailController,
                    prefixIcon: Image(
                      image: AssetImage(IconPath.emailIcon),
                      height: 20.h,
                      width: 20.w,
                    ),
                  ),
                  SizedBox(height: 16.h),
                  Row(
                    children: [
                      PrimaryText(
                        text: "Password",
                        fontWeight: FontWeight.w400,
                        fontSize: 14.sp,
                      ),
                    ],
                  ),
                  SizedBox(height: 10.h),
                  Obx(
                    () => CustomTextField(
                      hintText: ".................",
                      controller: authControllr.passwordController,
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
                  Obx(
                    () => Row(
                      children: [
                        Checkbox(
                          activeColor: AppColors.primary,
                          value: controller.isChecked.value,
                          onChanged: (val) {
                            controller.isChecked.value = val ?? false;
                          },
                        ),
                        SizedBox(width: 1), // spacing
                        PrimaryText(
                          text: "Remember me",
                          fontWeight: FontWeight.w400,
                          fontSize: 12.sp,
                        ),
                        Spacer(),
                        GestureDetector(
                          onTap: () {
                            AppRouter.route.pushNamed(RoutePath.resetPassword);
                          },
                          child: PrimaryText(
                            text: "Forget Password?",
                            fontWeight: FontWeight.w400,
                            fontSize: 12.sp,
                            color: AppColors.primary,
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 120.h),
                  Obx(
                    () => CustomButton(
                      text: "Log in",
                      fontSize: 18,
                      isLoading: authControllr.loginLoading.value.isLoading,
                      textColor: Colors.white,
                      backgroundColor: AppColors.primary,
                      onTap: () {
                        authControllr.login();
                      },
                    ),
                  ),
                  SizedBox(height: 16.h),
                  Obx(() {
                    bool isLoading = authControllr.googleLoginLoading.value.isLoading;
                    return GestureDetector(
                      onTap: isLoading
                          ? null // tap disable when loading
                          : () {
                        authControllr.loginWithGoogle();
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          color: isLoading ? Colors.grey : Color(0xFFF5F5F5),
                        ),
                        width: MediaQuery.of(context).size.width,
                        child: Padding(
                          padding: EdgeInsets.symmetric(vertical: 14.0.h),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              if (isLoading)
                                SizedBox(
                                  height: 24.h,
                                  width: 24.w,
                                  child: CircularProgressIndicator(strokeWidth: 2),
                                )
                              else
                                Image(
                                  image: AssetImage(IconPath.google),
                                  height: 24.h,
                                  width: 24.w,
                                ),
                              SizedBox(width: 12.w),
                              PrimaryText(
                                text: isLoading ? "Signing in..." : "Google sign in",
                                fontSize: 18.sp,
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  }),

                  SizedBox(height: 10.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      PrimaryText(text: "Don't have an account?", fontSize: 12),
                      GestureDetector(
                        onTap: () {
                          AppRouter.route.replaceNamed(RoutePath.signUpScreen);
                        },
                        child: PrimaryText(
                          text: " Sign up",
                          fontSize: 12,
                          color: AppColors.primary,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
