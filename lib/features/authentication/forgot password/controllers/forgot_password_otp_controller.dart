import 'package:get/get.dart';

class ForgotPasswordOtpController extends GetxController {
  var otp = ''.obs;

  void setOtp(String value) {
    otp.value = value;
  }

  void verifyOtp() {
    if (otp.value.length == 4) {

      print("OTP Verified: ${otp.value}");
    } else {
      print("Enter 4 digit OTP");
    }
  }

  void clearOtp() {
    otp.value = '';
  }
}
