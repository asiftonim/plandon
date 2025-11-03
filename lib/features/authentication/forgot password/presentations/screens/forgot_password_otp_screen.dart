import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import '../../../../../core/common/widgets/custom_button.dart';
import '../../../../../core/common/widgets/primary_text.dart';
import '../../../../../core/utils/constants/app_colors.dart';
import '../../../controller/auth_controller.dart';
import '../../../otp/controllers/otp_controller.dart';

class ForgotPasswordOtpScreen extends StatelessWidget {
  ForgotPasswordOtpScreen({super.key});

  final OtpController controller = Get.find<OtpController>();

  final List<TextEditingController> otpControllers = List.generate(
    4,
    (index) => TextEditingController(),
  );
  final AuthController authController = Get.find<AuthController>();

  @override
  Widget build(BuildContext context) {
    final bool isResetPassword =
        GoRouterState.of(context).extra as bool? ?? false;
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        surfaceTintColor: Colors.transparent,
        backgroundColor: Colors.white,
        leading: GestureDetector(
          onTap: () {
            Navigator.pop(context);
          },
          child: Icon(Icons.arrow_back),
        ),
        title: PrimaryText(
          text: "Verification Code",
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
                text: "Verification Code",
                fontSize: 20.sp,
                fontWeight: FontWeight.w600,
              ),
              SizedBox(height: 10.h),
              PrimaryText(
                text:
                    "Enter the verification code that we have sent to your email",
                fontSize: 14.sp,
                fontWeight: FontWeight.w400,
              ),
              SizedBox(height: 40.h),

              // 4-Digit OTP Fields
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 30.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: List.generate(4, (index) {
                    return SizedBox(
                      width: 55.w,
                      child: TextField(
                        controller: otpControllers[index],
                        keyboardType: TextInputType.number,
                        textAlign: TextAlign.center,
                        maxLength: 1,
                        onChanged: (val) {
                          if (val.length == 1 && index < 3) {
                            FocusScope.of(context).nextFocus();
                          }
                          controller.setOtp(
                            otpControllers.map((c) => c.text).join(),
                          );
                        },
                        decoration: InputDecoration(
                          counterText: "",
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                            borderSide: BorderSide(
                              color: Colors.blue, // border color
                              width: 0.2.w, // border width
                            ),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                            borderSide: BorderSide(
                              color: Colors.grey, // normal state color
                              width: 0.2,
                            ),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                            borderSide: BorderSide(
                              color: Colors.grey, // focused state color
                              width: 0.5.w,
                            ),
                          ),
                        ),
                      ),
                    );
                  }),
                ),
              ),

              SizedBox(height: 40.h),
              Obx(
                () => CustomButton(
                  text: "Continue",
                  backgroundColor: AppColors.primary,
                  textColor: Colors.white,
                  isLoading: authController.verifyOTPLoading.value.isLoading,
                  fontSize: 16.sp,
                  onTap: () {
                    authController.verifyOTP(
                      otpControllers.map((c) => c.text).join(),
                      true,
                    );
                  },
                ),
              ),

              SizedBox(height: 20.h),

              Obx(
                () => Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    PrimaryText(text: "Re-send code in", fontSize: 14.sp),
                    GestureDetector(
                      onTap: controller.isResendEnabled.value
                          ? () {
                              controller.resendOtp(
                                otpControllers,
                                controller.clearOtp,
                              );
                              authController.resendOTP(false, true);
                            }
                          : null,
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: PrimaryText(
                          text: controller.formattedTime,
                          fontSize: 14.sp,
                          color: controller.isResendEnabled.value
                              ? AppColors.primary
                              : Colors.grey,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
