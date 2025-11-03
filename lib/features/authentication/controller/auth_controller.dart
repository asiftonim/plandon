import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_sign_in/google_sign_in.dart';
import '../../../core/helper/shared_prefarenses_helper.dart';
import '../../../core/logging/logger.dart';
import '../../../core/service_class/network_caller/model/network_response.dart';
import '../../../core/service_class/network_caller/repository/network_caller.dart';
import '../../../core/utils/constants/app_const.dart';
import '../../../core/utils/constants/app_urls.dart';
import '../../../core/utils/constants/custom_toast.dart';
import '../../../routes/app_routes.dart';
import '../../profile/controllers/profile_controller.dart';

class AuthController extends GetxController {
  var isLoading = false.obs;
  final GoogleSignIn _googleSignIn = GoogleSignIn(
    scopes: ['email', 'profile'],

  );
  final ProfileController profileController = Get.find<ProfileController>();
  SharedPreferencesHelper preferencesHelper = SharedPreferencesHelper();
  TextEditingController emailController = TextEditingController(
    text: 'test1@gmail.com',
  );
  TextEditingController passwordController = TextEditingController(
    text: '123456',
  );
  TextEditingController nameController = TextEditingController(
    text: 'Md Nishad Miah',
  );
  TextEditingController usernameController = TextEditingController(
    text: 'nishad111',
  );
  TextEditingController phoneNumberController = TextEditingController(
    text: '0123456789',
  );
  TextEditingController confirmPasswordController = TextEditingController(
    text: '0123456789',
  );

  //=========== login ================
  Rx<RxStatus> loginLoading = Rx<RxStatus>(RxStatus.success());
  Future<void> login() async {
    loginLoading.value = RxStatus.loading();
    final body = {
      "email": emailController.text,
      "password": passwordController.text,
      "fcmToken": "tyterrtytrty",
    };

    try {
      final response = await NetworkCaller().postRequest(
        AppUrls.loginUrl,
        body: body,
      );
      AppLoggerHelper.info("respinse ${response.isSuccess}");
      AppLoggerHelper.info("respinse ${response.responseData}");

      if (response.isSuccess) {
        loginLoading.value = RxStatus.success();
        AppRouter.route.goNamed(RoutePath.simpleThreeTabNavBar);
        preferencesHelper.setString(
          AppConstants.accessToken,
          response.responseData['accessToken'],
        );
        preferencesHelper.setBool(AppConstants.isLogin, true);
        await profileController.getProfile();
        showCustomSnackBar("Login Successful", isError: false);
      } else if (response.statusCode == 404) {
        showCustomSnackBar("Account Not Found", isError: true);
        loginLoading.value = RxStatus.error();
      } else {
        showCustomSnackBar(
          "Error: ${response.responseData['message']}",
          isError: true,
        );
        loginLoading.value = RxStatus.error();
      }
    } catch (e) {
      AppLoggerHelper.error("Error: $e");
      loginLoading.value = RxStatus.error();
    } finally {
      loginLoading.value = RxStatus.success();
    }
  }

  //=========== signup ================
  Rx<RxStatus> singnUpLoading = Rx<RxStatus>(RxStatus.success());
  Future<void> signUp() async {
    singnUpLoading.value = RxStatus.loading();
    final body = {
      "userName": usernameController.text,
      "fullName": nameController.text,
      "email": emailController.text,
      "password": passwordController.text,
      "phoneNumber": phoneNumberController.text,
    };

    try {
      final response = await NetworkCaller().postRequest(
        AppUrls.createUser,
        body: body,
      );
      AppLoggerHelper.info("respinse ${response.isSuccess}");
      AppLoggerHelper.info("respinse ${response.responseData}");

      if (response.isSuccess) {
        singnUpLoading.value = RxStatus.success();
        preferencesHelper.setString(
          AppConstants.accessToken,
          response.responseData['accessToken'],
        );
        AppRouter.route.pushNamed(RoutePath.otpScreen);
        showCustomSnackBar("OTP Sent", isError: false);
      } else if (response.statusCode == 404) {
        showCustomSnackBar("Account Not Found", isError: true);
        singnUpLoading.value = RxStatus.error();
      } else {
        showCustomSnackBar(
          "Error: ${response.responseData['message']}",
          isError: true,
        );
        singnUpLoading.value = RxStatus.error();
      }
    } catch (e) {
      AppLoggerHelper.error("Error: $e");
      singnUpLoading.value = RxStatus.error();
    } finally {
      singnUpLoading.value = RxStatus.success();
    }
  }

  //=========== verify otp ================
  Rx<RxStatus> verifyOTPLoading = Rx<RxStatus>(RxStatus.success());
  Future<void> verifyOTP(String otp, bool isReset) async {
    verifyOTPLoading.value = RxStatus.loading();
    final body = {"otpCode": otp};

    try {
      final response = await NetworkCaller().postRequest(
        AppUrls.otpVerify,
        body: body,
        token: preferencesHelper.getString(AppConstants.accessToken),
      );
      AppLoggerHelper.info("respinse ${response.isSuccess}");
      AppLoggerHelper.info("respinse ${response.responseData}");

      if (response.isSuccess) {
        verifyOTPLoading.value = RxStatus.success();
        isReset
            ? AppRouter.route.pushReplacement(RoutePath.creatNewPasswordScreen)
            : AppRouter.route.pushReplacement(RoutePath.loginScreen);
        showCustomSnackBar(
          isReset ? "OTP Verified" : "Registered Successfully",
          isError: false,
        );
      } else if (response.statusCode == 404) {
        showCustomSnackBar("Account Not Found", isError: true);
        verifyOTPLoading.value = RxStatus.error();
      } else {
        showCustomSnackBar(
          "Error: ${response.responseData['message']}",
          isError: true,
        );
        verifyOTPLoading.value = RxStatus.error();
      }
    } catch (e) {
      AppLoggerHelper.error("Error: $e");
      verifyOTPLoading.value = RxStatus.error();
    } finally {
      verifyOTPLoading.value = RxStatus.success();
    }
  }

  //===========  Resend otp ================
  Rx<RxStatus> resendOTPLoading = Rx<RxStatus>(RxStatus.success());
  Future<void> resendOTP(bool isResetPassword, bool isReset) async {
    resendOTPLoading.value = RxStatus.loading();
    final body = {
      "identify": emailController.text,
      "otpType": isResetPassword || isReset
          ? "PASSWORD_RESET"
          : "EMAIL_VERIFICATION",
      "deliveryType": "email",
    };

    try {
      final response = await NetworkCaller().postRequest(
        AppUrls.resendOtp,
        body: body,
        token: preferencesHelper.getString(AppConstants.accessToken),
      );
      AppLoggerHelper.info("respinse ${response.isSuccess}");
      AppLoggerHelper.info("respinse ${response.responseData}");

      if (response.isSuccess) {
        resendOTPLoading.value = RxStatus.success();
        preferencesHelper.setString(
          AppConstants.accessToken,
          response.responseData['verifyToken'],
        );
        isResetPassword
            ? AppRouter.route.pushNamed(
                RoutePath.forgotPasswordOtpScreen,
                extra: isResetPassword,
              )
            : null;
        showCustomSnackBar(
          isResetPassword ? "OTP Sent" : "Resend OTP Successfully",
          isError: false,
        );
      } else if (response.statusCode == 404) {
        showCustomSnackBar("Account Not Found", isError: true);
        resendOTPLoading.value = RxStatus.error();
      } else {
        showCustomSnackBar(
          "Error: ${response.responseData['message']}",
          isError: true,
        );
        resendOTPLoading.value = RxStatus.error();
      }
    } catch (e) {
      AppLoggerHelper.error("Error: $e");
      resendOTPLoading.value = RxStatus.error();
    } finally {
      resendOTPLoading.value = RxStatus.success();
    }
  }

  //================= change password ===============
  TextEditingController newPassword = TextEditingController();
  TextEditingController confirmPassword = TextEditingController();
  Rx<RxStatus> changePasswordLoading = Rx<RxStatus>(RxStatus.success());
  Future<void> changePassword() async {
    changePasswordLoading.value = RxStatus.loading();
    final body = {"password": newPassword.text};

    try {
      final response = await NetworkCaller().patchRequest(
        AppUrls.resetPasword,
        body: body,
        token: SharedPreferencesHelper().getString(AppConstants.accessToken),
      );
      AppLoggerHelper.info("respinse ${response.isSuccess}");
      AppLoggerHelper.info("respinse ${response.responseData}");

      if (response.isSuccess) {
        changePasswordLoading.value = RxStatus.success();
        newPassword.clear();
        confirmPassword.clear();
        // AppRouter.route.goNamed(RoutePath.loginScreen);
        AppRouter.route.pushNamed(RoutePath.passwordChanged);
        showCustomSnackBar("Password Reset Successful", isError: false);
      } else if (response.statusCode == 404) {
        showCustomSnackBar("Account Not Found", isError: true);
        changePasswordLoading.value = RxStatus.error();
      } else {
        showCustomSnackBar(
          "Error: ${response.responseData['message']}",
          isError: true,
        );
        changePasswordLoading.value = RxStatus.error();
      }
    } catch (e) {
      AppLoggerHelper.error("Error: $e");
      changePasswordLoading.value = RxStatus.error();
    } finally {
      changePasswordLoading.value = RxStatus.success();
    }
  }

  //===========  Resend otp ================
  Rx<RxStatus> checkUserNameLoading = Rx<RxStatus>(RxStatus.success());
  RxBool isUserNameAvailable = false.obs;
  Future<void> userNameAvailability(String username) async {
    checkUserNameLoading.value = RxStatus.loading();
    try {
      final response = await NetworkCaller().getRequest(
        AppUrls.userNameCheck(username),
        token: preferencesHelper.getString(AppConstants.accessToken),
      );
      AppLoggerHelper.info("respinse ${response.isSuccess}");
      AppLoggerHelper.info("respinse ${response.responseData}");

      if (response.isSuccess) {
        checkUserNameLoading.value = RxStatus.success();
        isUserNameAvailable.value = response.responseData['exists']
            ? false
            : true;
      } else if (response.statusCode == 404) {
        showCustomSnackBar("Not Found", isError: true);
        checkUserNameLoading.value = RxStatus.success();
      } else {
        showCustomSnackBar(
          "Error: ${response.responseData['message']}",
          isError: true,
        );
        checkUserNameLoading.value = RxStatus.success();
      }
    } catch (e) {
      AppLoggerHelper.error("Error: $e");
      checkUserNameLoading.value = RxStatus.success();
    } finally {
      checkUserNameLoading.value = RxStatus.success();
    }
  }
//   ===================sign with google=============
  Rx<RxStatus> googleLoginLoading = Rx<RxStatus>(RxStatus.success());
  Future<void> loginWithGoogle() async {
    googleLoginLoading.value = RxStatus.loading();

    try {
      isLoading.value = true;

      final GoogleSignInAccount? account = await _googleSignIn.signIn();
      if (account == null) {
        isLoading.value = false;
        return;
      }

      final email = account.email;
      final username = account.displayName ?? email.split('@')[0];

      // API Call
      ResponseData response = await NetworkCaller().postRequest(
        AppUrls.socialLogin("google"),
        body: {
          'email': email,
          'fullName': username,
        },
      );
      isLoading.value = false;
      if (response.isSuccess) {
        final token = response.responseData['accessToken'] ??
            response.responseData['data']?['accessToken'];
        preferencesHelper.setString(
          AppConstants.accessToken,
          response.responseData['accessToken'],
        );

        if (token != null) {
          print("AccessToken: $token");
          AppRouter.route.replaceNamed(RoutePath.simpleThreeTabNavBar);
          showCustomSnackBar("Login Successful", isError: false);
        } else {
          debugPrint('AccessToken not found in response!');
        }
      } else {
        if (Get.context != null) {
          Get.snackbar(
            'Login Failed',
            response.errorMessage ?? 'Unknown error occurred',
            snackPosition: SnackPosition.BOTTOM,
          );
        } else {
          debugPrint('Login Failed: ${response.errorMessage}');
        }
      }
    } catch (e, s) {
      isLoading.value = false;
      debugPrint('Google Sign-In Error: $e');
      debugPrintStack(stackTrace: s);
      googleLoginLoading.value = RxStatus.success();

      if (Get.context != null) {
        Get.snackbar(
          'Error',
          'Google Sign-In failed: $e',
          snackPosition: SnackPosition.BOTTOM,
        );
      } else {
        debugPrint('Snackbar skipped: no context available');
      }
    }
  }
}
