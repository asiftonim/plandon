import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../../core/common/widgets/custom_button.dart';
import '../../../../core/common/widgets/custom_text_field.dart';
import '../../../../core/common/widgets/primary_text.dart';
import '../../../../core/utils/constants/app_colors.dart';
import '../../../../core/utils/constants/icon_path.dart';
import '../../controllers/profile_controller.dart';
import '../widgets/gender_dropdown_menu.dart';
import '../widgets/race_ethnicity_dropdown_menu.dart';

class EditProfileScreen extends StatelessWidget {
  EditProfileScreen({super.key});

  final ProfileController profileController = Get.find<ProfileController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        surfaceTintColor: Colors.transparent,
        backgroundColor: Colors.white,
        centerTitle: true,
        title: PrimaryText(
          text: "Edit Profile",
          fontSize: 20.sp,
          fontWeight: FontWeight.w500,
        ),
      ),
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.0.w, vertical: 20.h),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  PrimaryText(
                    text: "Full Name ",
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
                    controller: profileController.nameController,
                    prefixIcon: Image(
                      image: AssetImage(IconPath.user),
                      height: 20.h,
                      width: 20.w,
                    ),
                  ),
                  // SizedBox(height: 16.h,),
                  // PrimaryText(text: "User Name",
                  //   fontWeight: FontWeight.w400,
                  //   fontSize: 14.sp,
                  // ),SizedBox(height: 5.h,),
                  // PrimaryText(text: "Publicly visible",
                  //   fontWeight: FontWeight.w400,
                  //   fontSize: 10.sp,
                  //   color: AppColors.secondary,
                  // ),SizedBox(height: 8.h,),
                  // CustomTextField(
                  //   hintText: "Enter your username",
                  //   controller: userNameController,
                  //   prefixIcon:Image(
                  //     image: AssetImage(IconPath.user),
                  //     height: 20.h,
                  //     width: 20.w,
                  //   ),
                  // ),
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
                    controller: profileController.phoneNumberController,
                    prefixIcon: Image(
                      image: AssetImage(IconPath.phone),
                      height: 20.h,
                      width: 20.w,
                    ),
                  ),
                  // SizedBox(height: 16.h,),
                  // PrimaryText(text: "Email",
                  //   fontWeight: FontWeight.w400,
                  //   fontSize: 14.sp,
                  // ),SizedBox(height: 5.h,),
                  // PrimaryText(text: "Can be searched by others but not publicly visible. You can turn this off in Settings.",
                  //   fontWeight: FontWeight.w400,
                  //   fontSize: 10.sp,
                  //   color: AppColors.secondary,
                  // ),SizedBox(height: 8.h,),
                  // CustomTextField(
                  //   hintText: "yourmail@gmail.com",
                  //   controller: contactController,
                  //   prefixIcon:Image(
                  //     image: AssetImage(IconPath.emailIcon),
                  //     height: 20.h,
                  //     width: 20.w,
                  //   ),
                  // ),
                  SizedBox(height: 16.h),
                  PrimaryText(
                    text: "Demographics",
                    fontWeight: FontWeight.w400,
                    fontSize: 14.sp,
                  ),
                  SizedBox(height: 20.h),
                  PrimaryText(
                    text: "Birth year (YYYY)",
                    fontWeight: FontWeight.w400,
                    fontSize: 14.sp,
                  ),
                  SizedBox(height: 8.h),
                  CustomTextField(
                    hintText: "ex. 2025",
                    controller: profileController.birthYearController,
                    prefixIcon: Image(
                      image: AssetImage(IconPath.user),
                      height: 20.h,
                      width: 20.w,
                    ),
                  ),
                  SizedBox(height: 16.h),
                  PrimaryText(
                    text: "Gender",
                    fontWeight: FontWeight.w400,
                    fontSize: 14.sp,
                  ),
                  SizedBox(height: 8.h),
                  Obx(
                    () => GestureDetector(
                      onTap: () {
                        GenderDropdownMenu.show(context);
                      },
                      child: Container(
                        width: MediaQuery.of(context).size.width,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(
                            color: Colors.grey.withValues(alpha: 0.2),
                          ),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(18.0),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              PrimaryText(
                                text:
                                    profileController.selectedGenderShow.value,
                                color: AppColors.secondary,
                              ),
                              Icon(
                                Icons.keyboard_arrow_down_sharp,
                                color: AppColors.secondary,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 16.h),
                  PrimaryText(
                    text: "Race/Ethnicity",
                    fontWeight: FontWeight.w400,
                    fontSize: 14.sp,
                  ),
                  SizedBox(height: 8.h),
                  Obx(
                    () => GestureDetector(
                      onTap: () {
                        RaceEthnicityDropdownMenu.show(context);
                      },
                      child: Container(
                        width: MediaQuery.of(context).size.width,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(
                            color: Colors.grey.withValues(alpha: 0.2),
                          ),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(18.0),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              PrimaryText(
                                text: profileController
                                    .selectedEthnicityShow
                                    .value,
                                color: AppColors.secondary,
                              ),
                              Icon(
                                Icons.keyboard_arrow_down_sharp,
                                color: AppColors.secondary,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 59.h),
                  Obx(
                    () => CustomButton(
                      isLoading: profileController
                          .updateProfileLoading
                          .value
                          .isLoading,
                      borderRadius: 100,
                      text: "Save changes",
                      fontSize: 16.sp,
                      textColor: Colors.white,
                      backgroundColor: AppColors.primary,
                      onTap: () {
                        profileController.updateProfile(
                          profileController.profileModel.value.data!.id!,
                        );
                      },
                    ),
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
