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

class SignupScreens extends StatelessWidget {
  SignupScreens({super.key});

  final CheckboxControllersignin controller =
      Get.find<CheckboxControllersignin>();
  final AuthController authControllr = Get.find<AuthController>();
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Form(
        key: _formKey,
        child: SafeArea(
          child: Center(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.0.w),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        PrimaryText(
                          text: "Welcome",
                          fontWeight: FontWeight.w500,
                          fontSize: 20.sp,
                        ),
                      ],
                    ),
                    SizedBox(height: 10.h),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        PrimaryText(
                          text: "The smarter way to plan… and unplan.",
                          fontWeight: FontWeight.w400,
                          fontSize: 14.sp,
                        ),
                      ],
                    ),
                    SizedBox(height: 24.h),
                    PrimaryText(
                      text: "Full Name",
                      fontWeight: FontWeight.w400,
                      fontSize: 14.sp,
                    ),
                    SizedBox(height: 5.h),
                    PrimaryText(
                      text: "Publicly visible",
                      fontWeight: FontWeight.w400,
                      fontSize: 10.sp,
                      color: AppColors.secondary,
                    ),
                    SizedBox(height: 8.h),
                    CustomTextField(
                      hintText: "Enter your full name",
                      controller: authControllr.nameController,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter your full name';
                        }
                        return null;
                      },
                      prefixIcon: Image(
                        image: AssetImage(IconPath.user),
                        height: 20.h,
                        width: 20.w,
                      ),
                    ),
                    SizedBox(height: 16.h),
                    PrimaryText(
                      text: "User Name",
                      fontWeight: FontWeight.w400,
                      fontSize: 14.sp,
                    ),
                    SizedBox(height: 5.h),
                    PrimaryText(
                      text: "Publicly visible",
                      fontWeight: FontWeight.w400,
                      fontSize: 10.sp,
                      color: AppColors.secondary,
                    ),
                    SizedBox(height: 8.h),
                    CustomTextField(
                      hintText: "Enter your username",
                      controller: authControllr.usernameController,
                      onChanged: (value) async {
                        await authControllr.userNameAvailability(value);

                        // Trigger validation after API call
                        if (value.isNotEmpty) {
                          _formKey.currentState?.validate();
                        }
                      },
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter your username';
                        } else if (!authControllr.isUserNameAvailable.value) {
                          return 'Username already exists';
                        }
                        return null;
                      },
                      prefixIcon: Image(
                        image: AssetImage(IconPath.user),
                        height: 20.h,
                        width: 20.w,
                      ),
                    ),
                    SizedBox(height: 16.h),
                    PrimaryText(
                      text: "Contact number",
                      fontWeight: FontWeight.w400,
                      fontSize: 14.sp,
                    ),
                    SizedBox(height: 5.h),
                    PrimaryText(
                      text:
                          "Can be searched by others but not publicly visible. You can turn this off in Settings.",
                      fontWeight: FontWeight.w400,
                      fontSize: 10.sp,
                      color: AppColors.secondary,
                    ),
                    SizedBox(height: 8.h),
                    CustomTextField(
                      hintText: "Enter your contact number",
                      controller: authControllr.phoneNumberController,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter your contact number';
                        }
                        return null;
                      },
                      prefixIcon: Image(
                        image: AssetImage(IconPath.phone),
                        height: 20.h,
                        width: 20.w,
                      ),
                    ),
                    SizedBox(height: 16.h),
                    PrimaryText(
                      text: "Email",
                      fontWeight: FontWeight.w400,
                      fontSize: 14.sp,
                    ),
                    SizedBox(height: 5.h),
                    PrimaryText(
                      text:
                          "Can be searched by others but not publicly visible. You can turn this off in Settings.",
                      fontWeight: FontWeight.w400,
                      fontSize: 10.sp,
                      color: AppColors.secondary,
                    ),
                    SizedBox(height: 8.h),
                    CustomTextField(
                      hintText: "yourmail@gmail.com",
                      controller: authControllr.emailController,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter your email';
                        }
                        return null;
                      },
                      prefixIcon: Image(
                        image: AssetImage(IconPath.emailIcon),
                        height: 20.h,
                        width: 20.w,
                      ),
                    ),
                    SizedBox(height: 16.h),
                    PrimaryText(
                      text: "Password",
                      fontWeight: FontWeight.w400,
                      fontSize: 14.sp,
                    ),
                    SizedBox(height: 5.h),
                    Obx(
                      () => CustomTextField(
                        hintText: ".................",
                        controller: authControllr.passwordController,
                        obscureText: controller.isPasswordVisible.value,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter your password';
                          }
                          return null;
                        },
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
                    SizedBox(height: 16.h),
                    PrimaryText(
                      text: "Confirm Password",
                      fontWeight: FontWeight.w400,
                      fontSize: 14.sp,
                    ),
                    SizedBox(height: 5.h),
                    Obx(
                      () => CustomTextField(
                        hintText: ".................",
                        controller: authControllr.confirmPasswordController,
                        obscureText: controller.isPasswordVisible.value,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter your password';
                          }
                          return null;
                        },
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
                        ],
                      ),
                    ),
                    SizedBox(height: 24),
                    Obx(
                      () => CustomButton(
                        text: "Sign up",
                        fontSize: 18,
                        isLoading: authControllr.singnUpLoading.value.isLoading,
                        textColor: Colors.white,
                        backgroundColor: AppColors.primary,
                        onTap: () {
                          if (_formKey.currentState!.validate()) {
                            authControllr.signUp();
                          }
                        },
                      ),
                    ),
                    SizedBox(height: 16.h),
                    Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        color: Color(0xFFF5F5F5),
                      ),
                      width: MediaQuery.of(context).size.width,
                      child: Padding(
                        padding: EdgeInsets.symmetric(vertical: 14.0.h),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Image(
                              image: AssetImage(IconPath.google),
                              height: 24.h,
                              width: 24.w,
                            ),
                            SizedBox(width: 12.w),
                            PrimaryText(
                              text: "Google sign in",
                              fontSize: 18.sp,
                            ),
                          ],
                        ),
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.symmetric(
                        vertical: 20.0.h,
                        horizontal: 20.0.w,
                      ),
                      child: RichText(
                        text: TextSpan(
                          children: [
                            TextSpan(
                              text: "By signing up, you agree to our",
                              style: TextStyle(
                                fontSize: 10.sp,
                                fontWeight: FontWeight.w400,
                                color: AppColors.secondary,
                              ),
                            ),
                            TextSpan(
                              text: " Terms & Conditions ",
                              style: TextStyle(
                                fontSize: 10.sp,
                                fontWeight: FontWeight.bold,
                                color: AppColors.primary,
                              ),
                            ),
                            TextSpan(
                              text: "and",
                              style: TextStyle(
                                fontSize: 10.sp,
                                fontWeight: FontWeight.w400,
                                color: AppColors.secondary,
                              ),
                            ),
                            TextSpan(
                              text: " Privacy Policy.",
                              style: TextStyle(
                                fontSize: 10.sp,
                                fontWeight: FontWeight.w400,
                                color: AppColors.primary,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        PrimaryText(
                          text: "Don't have an account?",
                          fontSize: 12.sp,
                        ),
                        GestureDetector(
                          onTap: () {
                            AppRouter.route.pushNamed(RoutePath.loginScreen);
                          },
                          child: PrimaryText(
                            text: " Sign in",
                            fontSize: 12.sp,
                            color: AppColors.primary,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 50.h),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
