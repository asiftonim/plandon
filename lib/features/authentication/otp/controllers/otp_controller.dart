import 'dart:async';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/logging/logger.dart';

class OtpController extends GetxController {
  var otp = ''.obs;

  void setOtp(String value) {
    otp.value = value;
  }

  // void verifyOtp() {
  //   if (otp.value.length == 4) {
  //    } else {
  //     print("Enter 4 digit OTP");
  //   }
  // }

  void clearOtp() {
    otp.value = '';
  }

  // Reactive variable for the remaining seconds
  final RxInt remainingSeconds = 60.obs;

  final RxBool isResendEnabled = true.obs;
  Timer? _timer;

  // Start the countdown timer
  void startTimer() {
    isResendEnabled.value = false; // Disable resend button initially
    remainingSeconds.value = 60; // Reset to 43 seconds
    _timer?.cancel(); // Cancel any existing timer
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (remainingSeconds.value > 0) {
        remainingSeconds.value--;
      } else {
        isResendEnabled.value =
            true; // Enable resend button when timer reaches 0
        timer.cancel();
      }
    });
  }

  String get formattedTime {
    final minutes = remainingSeconds.value ~/ 60;
    final seconds = remainingSeconds.value % 60;
    return '$minutes:${seconds.toString().padLeft(2, '0')}';
  }

  // Handle resend OTP action
  void resendOtp(
    List<TextEditingController> otpControllers,
    Function clearOtp,
  ) {
    if (isResendEnabled.value) {
      otpControllers.forEach((c) => c.clear());
      clearOtp();
      startTimer(); 
      AppLoggerHelper.info("Resend OTP pressed");
    }
  }

  @override
  void onClose() {
    _timer?.cancel(); // Clean up the timer
    super.onClose();
  }
}
