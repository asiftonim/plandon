import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../../core/common/widgets/primary_text.dart';
import '../../controllers/profile_controller.dart';

class GenderDropdownMenu {
  final ProfileController profileController = Get.find<ProfileController>();

  static void show(BuildContext context) {
    final RenderBox button = context.findRenderObject() as RenderBox;
    final RenderBox overlay =
        Overlay.of(context).context.findRenderObject() as RenderBox;

    final RelativeRect position = RelativeRect.fromRect(
      Rect.fromPoints(
        button.localToGlobal(
          Offset(button.size.width - 20, 700),
          ancestor: overlay,
        ),
        button.localToGlobal(
          button.size.bottomRight(const Offset(-20, 80)),
          ancestor: overlay,
        ),
      ),
      Offset.zero & overlay.size,
    );

    showMenu(
      context: context,
      position: position,
      color: Colors.white,
      items: [
        PopupMenuItem(
          onTap: () {
            Get.find<ProfileController>().selectedGender.value = 'woman';
            Get.find<ProfileController>().selectedGenderShow.value = 'Woman';
          },
          child: Center(
            child: PrimaryText(
              text: 'Woman',
              fontSize: 12.sp,
              fontWeight: FontWeight.w400,
            ),
          ),
        ),
        PopupMenuItem(
          onTap: () {
            Get.find<ProfileController>().selectedGender.value = 'man';
            Get.find<ProfileController>().selectedGenderShow.value = 'Man';
          },
          child: Center(
            child: PrimaryText(
              text: 'Man',
              fontSize: 12.sp,
              fontWeight: FontWeight.w400,
            ),
          ),
        ),
        PopupMenuItem(
          onTap: () {
            Get.find<ProfileController>().selectedGender.value = 'non_binary';
            Get.find<ProfileController>().selectedGenderShow.value = 'Non-binary';
          },
          child: Center(
            child: PrimaryText(
              text: 'Non-binary',
              fontSize: 12.sp,
              fontWeight: FontWeight.w400,
            ),
          ),
        ),
        PopupMenuItem(
          onTap: () {
            Get.find<ProfileController>().selectedGender.value = 'transgender_woman';
            Get.find<ProfileController>().selectedGenderShow.value = 'Transgender Woman';
          },
          child: Center(
            child: PrimaryText(
              text: 'Transgender Woman',
              fontSize: 12.sp,
              fontWeight: FontWeight.w400,
            ),
          ),
        ),
        PopupMenuItem(
          onTap: () {
            Get.find<ProfileController>().selectedGender.value = 'transgender_man';
            Get.find<ProfileController>().selectedGenderShow.value = 'Transgender Man';
          },
          child: Center(
            child: PrimaryText(
              text: 'Transgender Man',
              fontSize: 12.sp,
              fontWeight: FontWeight.w400,
            ),
          ),
        ),
        PopupMenuItem(
          onTap: () {
            Get.find<ProfileController>().selectedGender.value = 'genderqueer_or_gnc';
            Get.find<ProfileController>().selectedGenderShow.value = 'Genderqueer or Gender Non-conforming';
          },
          child: Center(
            child: PrimaryText(
              text: 'Genderqueer or Gender Non-conforming',
              fontSize: 12.sp,
              fontWeight: FontWeight.w400,
            ),
          ),
        ),
        PopupMenuItem(
          onTap: () {
            Get.find<ProfileController>().selectedGender.value = 'prefer_to_self_describe';
            Get.find<ProfileController>().selectedGenderShow.value = 'Prefer to Self-describe';
          },
          child: Center(
            child: PrimaryText(
              text: 'Prefer to Self-describe',
              fontSize: 12.sp,
              fontWeight: FontWeight.w400,
            ),
          ),
        ),
        PopupMenuItem(
          onTap: () {
            Get.find<ProfileController>().selectedGender.value = 'prefer_not_to_say';
            Get.find<ProfileController>().selectedGenderShow.value = 'Prefer not to say';
          },
          child: Center(
            child: PrimaryText(
              text: 'Prefer not to say',
              fontSize: 12.sp,
              fontWeight: FontWeight.w400,
            ),
          ),
        ),
      ],
    );
  }
}