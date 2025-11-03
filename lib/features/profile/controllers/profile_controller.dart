import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import '../../../core/helper/shared_prefarenses_helper.dart';
import '../../../core/logging/logger.dart';
import '../../../core/service_class/network_caller/repository/network_caller.dart';
import '../../../core/utils/constants/app_const.dart';
import '../../../core/utils/constants/app_urls.dart';
import '../../../core/utils/constants/custom_toast.dart';
import '../../../routes/app_routes.dart';
import '../models/profile_model.dart';

class ProfileController extends GetxController {
  SharedPreferencesHelper preferencesHelper = SharedPreferencesHelper();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController nameController = TextEditingController();
  TextEditingController usernameController = TextEditingController();
  TextEditingController phoneNumberController = TextEditingController();
  TextEditingController birthYearController = TextEditingController();
  RxString selectedGender = "".obs;
  RxString selectedGenderShow = "Select the option that best describes you".obs;
  RxString selectedEthnicity = "".obs;
  RxString selectedEthnicityShow =
      "Select the option that best describes you".obs;
  @override
  void onInit() {
    super.onInit();
    getProfile();
  }

  //========= Image Picker GetX Controller Code ===========//

  final Rx<File?> selectedImage = Rx<File?>(null);
  final ImagePicker _picker = ImagePicker();

  // Pick an image from the gallery
  Future<void> pickImageFromGallery() async {
    final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      selectedImage.value = File(image.path);
    }
  }

  // Pick an image using the camera
  Future<void> pickImageFromCamera() async {
    final XFile? image = await _picker.pickImage(source: ImageSource.camera);
    if (image != null) {
      selectedImage.value = File(image.path);
    }
  }

  //================= update Profile ===============
  Rx<RxStatus> updateProfileImageLoading = Rx<RxStatus>(RxStatus.success());
  Future<void> updateProfileImage(String id) async {
    updateProfileImageLoading.value = RxStatus.loading();

    try {
      final response = await NetworkCaller().patchImageRequest(
        AppUrls.userProfileUpdate(id),
        imageFile: selectedImage.value!,
        token: SharedPreferencesHelper().getString(AppConstants.accessToken),
      );
      AppLoggerHelper.info("respinse ${response.isSuccess}");
      AppLoggerHelper.info("respinse ${response.responseData}");

      if (response.isSuccess) {
        updateProfileImageLoading.value = RxStatus.success();
        showCustomSnackBar("Profile Picture Update Successful", isError: false);
      } else if (response.statusCode == 404) {
        showCustomSnackBar("Account Not Found", isError: true);
        updateProfileImageLoading.value = RxStatus.error();
      } else {
        showCustomSnackBar(
          "Error: ${response.responseData['message']}",
          isError: true,
        );
        updateProfileImageLoading.value = RxStatus.error();
      }
    } catch (e) {
      AppLoggerHelper.error("Error: $e");
      updateProfileImageLoading.value = RxStatus.error();
    } finally {
      updateProfileImageLoading.value = RxStatus.success();
    }
  }

  //===================== get me ===========================
  Rx<ProfileModel> profileModel = ProfileModel().obs;
  Rx<RxStatus> profileLoading = Rx<RxStatus>(RxStatus.success());
  Future<void> getProfile() async {
    profileLoading.value = RxStatus.loading();

    try {
      if (preferencesHelper.getString(AppConstants.accessToken) == null) {
        return;
      }
      final response = await NetworkCaller().getRequest(
        AppUrls.userProfile,
        token: preferencesHelper.getString(AppConstants.accessToken),
      );
      AppLoggerHelper.info("respinse ${response.isSuccess}");
      AppLoggerHelper.info("respinse ${response.responseData}");

      if (response.isSuccess) {
        profileLoading.value = RxStatus.success();
        profileModel.value = ProfileModel(
          success: true,
          message: "Profile retrieved successfully",
          data: Data.fromJson(response.responseData),
        );
        nameController.text = profileModel.value.data?.fullName ?? "";
        phoneNumberController.text = profileModel.value.data?.phoneNumber ?? "";
        birthYearController.text =
            profileModel.value.data?.birthYear.toString() ?? "";

        setGender(profileModel.value.data?.gender ?? "");
        setEthnicity(profileModel.value.data?.raceEthnicity ?? "");
      } else if (response.statusCode == 404) {
        showCustomSnackBar("Account Not Found", isError: true);
        profileLoading.value = RxStatus.error();
      } else {
        showCustomSnackBar(
          "Error: ${response.responseData['message']}",
          isError: true,
        );
        profileLoading.value = RxStatus.error();
      }
    } catch (e) {
      AppLoggerHelper.error("Error: $e");
      profileLoading.value = RxStatus.error();
    } finally {
      profileLoading.value = RxStatus.success();
    }
  }

  void setGender(String gender) {
    selectedGender.value = gender;
    switch (gender) {
      case 'woman':
        selectedGenderShow.value = 'Woman';
        break;
      case 'man':
        selectedGenderShow.value = 'Man';
        break;
      case 'non_binary':
        selectedGenderShow.value = 'Non-binary';
        break;
      case 'transgender_woman':
        selectedGenderShow.value = 'Transgender Woman';
        break;
      case 'transgender_man':
        selectedGenderShow.value = 'Transgender Man';
        break;
      case 'genderqueer_or_gnc':
        selectedGenderShow.value = 'Genderqueer or Gender Non-conforming';
        break;
      case 'prefer_to_self_describe':
        selectedGenderShow.value = 'Prefer to Self-describe';
        break;
      case 'prefer_not_to_say':
        selectedGenderShow.value = 'Prefer not to say';
        break;
      default:
        selectedGenderShow.value = '';
        break;
    }
  }

  void setEthnicity(String ethnicity) {
    selectedEthnicity.value = ethnicity;
    switch (ethnicity) {
      case 'black_african':
        selectedEthnicityShow.value = 'Black/African';
        break;
      case 'white_european':
        selectedEthnicityShow.value = 'White/European';
        break;
      case 'middle_eastern_north_african':
        selectedEthnicityShow.value = 'Middle Eastern/North African';
        break;
      case 'south_asian':
        selectedEthnicityShow.value = 'South Asian';
        break;
      case 'east_asian':
        selectedEthnicityShow.value = 'East Asian';
        break;
      case 'southeast_asian':
        selectedEthnicityShow.value = 'Southeast Asian';
        break;
      case 'central_asian':
        selectedEthnicityShow.value = 'Central Asian';
        break;
      case 'latin_american_hispanic':
        selectedEthnicityShow.value = 'Latin American/Hispanic';
        break;
      case 'indigenous_first_nations':
        selectedEthnicityShow.value = 'Indigenous/First Nations';
        break;
      case 'mixed_multiracial':
        selectedEthnicityShow.value = 'Mixed/Multiracial';
        break;
      case 'other':
        selectedEthnicityShow.value = 'Other';
        break;
      case 'prefer_not_to_say':
        selectedEthnicityShow.value = 'Prefer not to say';
        break;
      default:
        selectedEthnicityShow.value = '';
        break;
    }
  }

  //================= update Profile ===============
  Rx<RxStatus> updateProfileLoading = Rx<RxStatus>(RxStatus.success());
  Future<void> updateProfile(String id) async {
    updateProfileLoading.value = RxStatus.loading();
    final body = {
      "userData": {
        "fullName": nameController.text,
        "phoneNumber": phoneNumberController.text,
        "birthYear": int.tryParse(birthYearController.text),
        "gender": selectedGender.value,
        "raceEthnicity": selectedEthnicity.value,
      },
    };

    try {
      final response = await NetworkCaller().patchRequest(
        AppUrls.userProfileUpdate(id),
        body: body,
        token: SharedPreferencesHelper().getString(AppConstants.accessToken),
      );
      AppLoggerHelper.info("respinse ${response.isSuccess}");
      AppLoggerHelper.info("respinse ${response.responseData}");

      if (response.isSuccess) {
        updateProfileLoading.value = RxStatus.success();
        getProfile();
        AppRouter.route.pop();
        showCustomSnackBar("Profile Update Successful", isError: false);
      } else if (response.statusCode == 404) {
        showCustomSnackBar("Account Not Found", isError: true);
        updateProfileLoading.value = RxStatus.error();
      } else {
        showCustomSnackBar(
          "Error: ${response.responseData['message']}",
          isError: true,
        );
        updateProfileLoading.value = RxStatus.error();
      }
    } catch (e) {
      AppLoggerHelper.error("Error: $e");
      updateProfileLoading.value = RxStatus.error();
    } finally {
      updateProfileLoading.value = RxStatus.success();
    }
  }

  TextEditingController oldPassword = TextEditingController();
  TextEditingController newPassword = TextEditingController();
  TextEditingController retypeNewPassword = TextEditingController();

  //================= change password ===============
  Rx<RxStatus> changePasswordLoading = Rx<RxStatus>(RxStatus.success());
  Future<void> changePassword() async {
    changePasswordLoading.value = RxStatus.loading();
    final body = {
      "oldPassword": oldPassword.text,
      "newPassword": newPassword.text,
    };

    try {
      final response = await NetworkCaller().patchRequest(
        AppUrls.changePassword,
        body: body,
        token: SharedPreferencesHelper().getString(AppConstants.accessToken),
      );
      AppLoggerHelper.info("respinse ${response.isSuccess}");
      AppLoggerHelper.info("respinse ${response.responseData}");

      if (response.isSuccess) {
        changePasswordLoading.value = RxStatus.success();
        oldPassword.clear();
        newPassword.clear();
        retypeNewPassword.clear();
        AppRouter.route.pop();
        showCustomSnackBar("Password Change Successful", isError: false);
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
}
