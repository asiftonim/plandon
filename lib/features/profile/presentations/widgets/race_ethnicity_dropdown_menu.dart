import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';


import '../../../../core/common/widgets/primary_text.dart';
import '../../controllers/profile_controller.dart';

class RaceEthnicityDropdownMenu {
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
            Get.find<ProfileController>().selectedEthnicity.value = 'black_african';
            Get.find<ProfileController>().selectedEthnicityShow.value = 'Black/African';
          },
          child: Center(
            child: PrimaryText(
              text: 'Black/African',
              fontSize: 12.sp,
              fontWeight: FontWeight.w400,
            ),
          ),
        ),
        PopupMenuItem(
          onTap: () {
            Get.find<ProfileController>().selectedEthnicity.value = 'white_european';
            Get.find<ProfileController>().selectedEthnicityShow.value = 'White/European';
          },
          child: Center(
            child: PrimaryText(
              text: 'White/European',
              fontSize: 12.sp,
              fontWeight: FontWeight.w400,
            ),
          ),
        ),
        PopupMenuItem(
          onTap: () {
            Get.find<ProfileController>().selectedEthnicity.value = 'middle_eastern_north_african';
            Get.find<ProfileController>().selectedEthnicityShow.value = 'Middle Eastern/North African';
          },
          child: Center(
            child: PrimaryText(
              text: 'Middle Eastern/North African',
              fontSize: 12.sp,
              fontWeight: FontWeight.w400,
            ),
          ),
        ),
        PopupMenuItem(
          onTap: () {
            Get.find<ProfileController>().selectedEthnicity.value = 'south_asian';
            Get.find<ProfileController>().selectedEthnicityShow.value = 'South Asian';
          },
          child: Center(
            child: PrimaryText(
              text: 'South Asian',
              fontSize: 12.sp,
              fontWeight: FontWeight.w400,
            ),
          ),
        ),
        PopupMenuItem(
          onTap: () {
            Get.find<ProfileController>().selectedEthnicity.value = 'east_asian';
            Get.find<ProfileController>().selectedEthnicityShow.value = 'East Asian';
          },
          child: Center(
            child: PrimaryText(
              text: 'East Asian',
              fontSize: 12.sp,
              fontWeight: FontWeight.w400,
            ),
          ),
        ),
        PopupMenuItem(
          onTap: () {
            Get.find<ProfileController>().selectedEthnicity.value = 'southeast_asian';
            Get.find<ProfileController>().selectedEthnicityShow.value = 'Southeast Asian';
          },
          child: Center(
            child: PrimaryText(
              text: 'Southeast Asian',
              fontSize: 12.sp,
              fontWeight: FontWeight.w400,
            ),
          ),
        ),
        PopupMenuItem(
          onTap: () {
            Get.find<ProfileController>().selectedEthnicity.value = 'central_asian';
            Get.find<ProfileController>().selectedEthnicityShow.value = 'Central Asian';
          },
          child: Center(
            child: PrimaryText(
              text: 'Central Asian',
              fontSize: 12.sp,
              fontWeight: FontWeight.w400,
            ),
          ),
        ),
        PopupMenuItem(
          onTap: () {
            Get.find<ProfileController>().selectedEthnicity.value = 'latin_american_hispanic';
            Get.find<ProfileController>().selectedEthnicityShow.value = 'Latin American/Hispanic';
          },
          child: Center(
            child: PrimaryText(
              text: 'Latin American/Hispanic',
              fontSize: 12.sp,
              fontWeight: FontWeight.w400,
            ),
          ),
        ),
        PopupMenuItem(
          onTap: () {
            Get.find<ProfileController>().selectedEthnicity.value = 'indigenous_first_nations';
            Get.find<ProfileController>().selectedEthnicityShow.value = 'Indigenous/First Nations';
          },
          child: Center(
            child: PrimaryText(
              text: 'Indigenous/First Nations',
              fontSize: 12.sp,
              fontWeight: FontWeight.w400,
            ),
          ),
        ),
        PopupMenuItem(
          onTap: () {
            Get.find<ProfileController>().selectedEthnicity.value = 'mixed_multiracial';
            Get.find<ProfileController>().selectedEthnicityShow.value = 'Mixed/Multiracial';
          },
          child: Center(
            child: PrimaryText(
              text: 'Mixed/Multiracial',
              fontSize: 12.sp,
              fontWeight: FontWeight.w400,
            ),
          ),
        ),
        PopupMenuItem(
          onTap: () {
            Get.find<ProfileController>().selectedEthnicity.value = 'other';
            Get.find<ProfileController>().selectedEthnicityShow.value = 'Other';
          },
          child: Center(
            child: PrimaryText(
              text: 'Other',
              fontSize: 12.sp,
              fontWeight: FontWeight.w400,
            ),
          ),
        ),
        PopupMenuItem(
          onTap: () {
            Get.find<ProfileController>().selectedEthnicity.value = 'prefer_not_to_say';
            Get.find<ProfileController>().selectedEthnicityShow.value = 'Prefer not to say';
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