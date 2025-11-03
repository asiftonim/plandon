import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:get/get.dart';
import '../../../../core/common/widgets/custom_dialog_box.dart';
import '../../../../core/common/widgets/primary_text.dart';
import '../../../../core/helper/shared_prefarenses_helper.dart';
import '../../../../core/utils/constants/app_colors.dart';
import '../../../../core/utils/constants/icon_path.dart';
import '../../../../routes/app_routes.dart';
import '../../controllers/profile_controller.dart';

class ProfileScreens extends StatelessWidget {
  ProfileScreens({super.key});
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
          text: "Profile",
          fontWeight: FontWeight.w500,
          fontSize: 20.sp,
        ),
      ),
      body: Obx(() {
        final result = profileController.profileModel.value.data;

        return Center(
          child: Padding(
            padding: EdgeInsets.symmetric(vertical: 20.0.h, horizontal: 36.w),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  Center(
                    child:
                        profileController
                                .updateProfileImageLoading
                                .value
                                .isLoading ||
                            profileController
                                .updateProfileLoading
                                .value
                                .isLoading ||
                            profileController.profileLoading.value.isLoading
                        ? SpinKitRotatingCircle(color: AppColors.primary)
                        : CircleAvatar(
                            radius: 55.r,
                            backgroundImage:
                                profileController.selectedImage.value == null
                                ? (result?.avatar != null)
                                      ? NetworkImage(
                                          result?.avatar ??
                                              'https://randomuser.me/api/portraits/men/34.jpg',
                                        )
                                      : NetworkImage(
                                          'https://randomuser.me/api/portraits/men/34.jpg',
                                        )
                                : FileImage(
                                    profileController.selectedImage.value!,
                                  ),
                          ),
                  ),

                  SizedBox(height: 20.h),
                  GestureDetector(
                    onTap: () => profileController.pickImageFromGallery().then(
                      (_) => profileController.updateProfileImage(
                        result?.id ?? "",
                      ),
                    ),
                    child: Container(
                      width: 161.w,
                      height: 30.h,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(50.r),
                        border: Border.all(color: Colors.grey, width: 1),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          PrimaryText(
                            text: "Change image",
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w400,
                            color: AppColors.secondary,
                          ),
                          SizedBox(width: 6.w),
                          Image.asset(
                            IconPath.editIcon,
                            height: 20.h,
                            width: 20.w,
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: 12.sp),
                  SizedBox(
                    width: 300.w,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Flexible(
                          child: PrimaryText(
                            text: result?.email ?? "Email",
                            fontSize: 16.sp,
                            maxLines: 1,
                            fontWeight: FontWeight.w400,
                            color: AppColors.secondary,
                          ),
                        ),
                        SizedBox(width: 8.w),
                        Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(50.r),
                            border: Border.all(
                              color: result?.isEmailVerified == true
                                  ? AppColors.primary
                                  : Colors.transparent,
                              width: 1.4,
                            ),
                            color: result?.isEmailVerified == true
                                ? Colors.transparent
                                : Color(0xFFFAAD14),
                          ),
                          child: Padding(
                            padding: EdgeInsets.symmetric(
                              horizontal: 8.0.w,
                              vertical: 4.0.h,
                            ),
                            child: PrimaryText(
                              text: result?.isEmailVerified == true
                                  ? "Verified"
                                  : "Verify Now",
                              fontSize: 12.sp,
                              color: result?.isEmailVerified == true
                                  ? AppColors.primary
                                  : Colors.white,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 8.h),
                  SizedBox(
                    width: 300.w,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Flexible(
                          child: PrimaryText(
                            text: result?.phoneNumber ?? "Phone",
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w400,
                            color: AppColors.secondary,
                          ),
                        ),
                        SizedBox(width: 8.w),
                        Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(50.r),
                            border: Border.all(
                              color: result?.isPhoneVerified == true
                                  ? AppColors.primary
                                  : Colors.transparent,
                              width: 1.4,
                            ),
                            color: result?.isPhoneVerified == true
                                ? Colors.transparent
                                : Color(0xFFFAAD14),
                          ),
                          child: Padding(
                            padding: EdgeInsets.symmetric(
                              horizontal: 8.0.w,
                              vertical: 4.0.h,
                            ),
                            child: PrimaryText(
                              text: result?.isPhoneVerified == true
                                  ? "Verified"
                                  : "Verify Now",
                              fontSize: 12.sp,
                              color: result?.isPhoneVerified == true
                                  ? AppColors.primary
                                  : Colors.white,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 40.h),
                  GestureDetector(
                    onTap: () {
                      AppRouter.route.pushNamed(RoutePath.editProfileScreen);
                    },
                    child: Row(
                      children: [
                        Image(
                          image: AssetImage(IconPath.editProfileIcon),
                          height: 20.h,
                          width: 20.w,
                        ),
                        SizedBox(width: 10.w),
                        PrimaryText(
                          text: "Edit Profile",
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w400,
                          color: AppColors.secondary,
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 5.h),
                  Divider(color: Colors.grey.withValues(alpha: 0.2)),
                  SizedBox(height: 5.h),
                  GestureDetector(
                    onTap: () {
                      // Get.to(() => ChangePasswordScreen());
                      AppRouter.route.pushNamed(RoutePath.changePasswordScreen);
                    },
                    child: Row(
                      children: [
                        Image(
                          image: AssetImage(IconPath.ChangePasswordIcon),
                          height: 20.h,
                          width: 20.w,
                        ),
                        SizedBox(width: 10.w),
                        PrimaryText(
                          text: "Change Password",
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w400,
                          color: AppColors.secondary,
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 5.h),
                  Divider(color: Colors.grey.withValues(alpha: 0.2)),
                  SizedBox(height: 5.h),
                  GestureDetector(
                    onTap: () {
                      // Get.to(() => NotificationsSettingsScreen());
                      AppRouter.route.pushNamed(
                        RoutePath.notificationsSettingsScreen,
                      );
                    },
                    child: Row(
                      children: [
                        Image(
                          image: AssetImage(IconPath.Notifications),
                          height: 20.h,
                          width: 20.w,
                        ),
                        SizedBox(width: 10.w),
                        PrimaryText(
                          text: "Notifications",
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w400,
                          color: AppColors.secondary,
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 5.h),
                  Divider(color: Colors.grey.withValues(alpha: 0.2)),
                  SizedBox(height: 5.h),
                  GestureDetector(
                    onTap: () {
                      // Get.to(() => PrivacyAmdConsent());
                      AppRouter.route.pushNamed(RoutePath.privacyAmdConsent);
                    },
                    child: Row(
                      children: [
                        Image(
                          image: AssetImage(IconPath.privacyConsent),
                          height: 20.h,
                          width: 20.w,
                        ),
                        SizedBox(width: 10.w),
                        PrimaryText(
                          text: "Privacy & Consent",
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w400,
                          color: AppColors.secondary,
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 5.h),
                  Divider(color: Colors.grey.withValues(alpha: 0.2)),
                  SizedBox(height: 5.h),
                  GestureDetector(
                    onTap: () {
                      // Get.to(() => PrivacyPolicyScreen());
                      AppRouter.route.pushNamed(RoutePath.privacyPolicyScreen);
                    },
                    child: Row(
                      children: [
                        Image(
                          image: AssetImage(IconPath.PrivacyPolicyicon),
                          height: 20.h,
                          width: 20.w,
                        ),
                        SizedBox(width: 10.w),
                        PrimaryText(
                          text: "Privacy Policy",
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w400,
                          color: AppColors.secondary,
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 5.h),
                  Divider(color: Colors.grey.withValues(alpha: 0.2)),
                  SizedBox(height: 5.h),
                  GestureDetector(
                    onTap: () {
                      // Get.to(() => TermsAndConditionsScreen());
                      AppRouter.route.pushNamed(
                        RoutePath.termsAndConditionsScreen,
                      );
                    },
                    child: Row(
                      children: [
                        Image(
                          image: AssetImage(IconPath.PrivacyPolicyicon),
                          height: 20.h,
                          width: 20.w,
                        ),
                        SizedBox(width: 10.w),
                        PrimaryText(
                          text: "Terms & Conditions",
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w400,
                          color: AppColors.secondary,
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 5.h),
                  Divider(color: Colors.grey.withValues(alpha: 0.2)),
                  SizedBox(height: 5.h),
                  GestureDetector(
                    onTap: () {
                      AppRouter.route.pushNamed(
                        RoutePath.communityAndGuidelinesScreens,
                      );
                    },
                    child: Row(
                      children: [
                        Image(
                          image: AssetImage(IconPath.communityGuidelines),
                          height: 20.h,
                          width: 20.w,
                        ),
                        SizedBox(width: 10.w),
                        PrimaryText(
                          text: "Community Guidelines",
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w400,
                          color: AppColors.secondary,
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 5.h),
                  Divider(color: Colors.grey.withValues(alpha: 0.2)),
                  SizedBox(height: 5.h),
                  GestureDetector(
                    onTap: () {
                      showDialog(
                        context: context,
                        builder: (context) => CustomDialogBox(
                          leftButtonText: "Yes",
                          rightButtonText: "No",
                          title: "Are you sure that you want to log out?",
                          image: Image(
                            image: AssetImage(IconPath.logouticon),
                            height: 24.h,
                            width: 24.h,
                          ),
                          onPressed: () {
                            SharedPreferencesHelper().clear();
                            AppRouter.route.replaceNamed(RoutePath.loginScreen);
                          },
                          description: '',
                        ),
                      );
                    },
                    child: Container(
                      decoration: BoxDecoration(),
                      child: Row(
                        children: [
                          Image(
                            image: AssetImage(IconPath.logout),
                            height: 20.h,
                            width: 20.w,
                          ),
                          SizedBox(width: 10.w),
                          PrimaryText(
                            text: "Logout",
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w400,
                            color: Colors.red,
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: 5.h),
                  Divider(color: Colors.grey.withValues(alpha: 0.2)),
                  SizedBox(height: 5.h),
                  GestureDetector(
                    onTap: () {
                      showDialog(
                        context: context,
                        builder: (context) => CustomDialogBox(
                          leftButtonText: "Yes",
                          rightButtonText: "No",
                          title:
                              "Are you sure that you want to delete your account?",
                          image: Image(
                            image: AssetImage(IconPath.deleteIcon),
                            height: 24.h,
                            width: 24.h,
                          ),
                          onPressed: () {
                            Navigator.of(context).pop();
                          },
                          description:
                              'All of your data will be deleted permanently.',
                        ),
                      );
                    },
                    child: Row(
                      children: [
                        Image(
                          image: AssetImage(IconPath.deletProfileIcon),
                          height: 20.h,
                          width: 20.w,
                        ),
                        SizedBox(width: 10.w),
                        PrimaryText(
                          text: "Delete Account",
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w400,
                          color: Colors.red,
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 5.h),
                  Divider(color: Colors.grey.withValues(alpha: 0.2)),
                ],
              ),
            ),
          ),
        );
      }),
    );
  }
}
