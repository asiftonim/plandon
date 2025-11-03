import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../../../../core/common/widgets/custom_button.dart';
import '../../../../core/common/widgets/primary_text.dart';
import '../../../../core/utils/constants/app_colors.dart';
import '../../controllers/notifications_settings_controllers.dart';
class NotificationsSettingsScreen extends StatelessWidget {
  NotificationsSettingsScreen({super.key});
  final NotificationSettingController controller = Get.put(NotificationSettingController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
          centerTitle: true,
          backgroundColor: Colors.white,
          surfaceTintColor: Colors.transparent,
          title:PrimaryText(text: "Notification settings",
            fontSize: 20.sp,
            fontWeight: FontWeight.w500,
          )),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Obx(
              () => ListView(
            children: [
              _buildSwitchTile(
                title: "Event Invites",
                subtitle: "Get notified when you're invited to an event",
                value: controller.locationSharing.value,
                onChanged: (val) => controller.locationSharing.value = val,
              ),
              _buildSwitchTile(
                title: "Plan Reminders",
                subtitle: "Get notified when a plan is coming up",
                value: controller.personalizedAds.value,
                onChanged: (val) => controller.personalizedAds.value = val,
              ),
              _buildSwitchTile(
                title: "Plan Cancelled",
                subtitle: "Get notified when a plan is cancelled",
                value: controller.searchByPhone.value,
                onChanged: (val) => controller.searchByPhone.value = val,
              ),
              SizedBox(height: 400.h,),
              CustomButton(
                borderRadius:100,
                text: "Save changes",
                fontSize: 16.sp,
                textColor: Colors.white,
                backgroundColor: AppColors.primary,
                onTap: () {
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSwitchTile({
    required String title,
    required String subtitle,
    required bool value,
    required Function(bool) onChanged,
  }) {
    return SwitchListTile(
      contentPadding: const EdgeInsets.symmetric(vertical: 4, horizontal: 0),
      title: PrimaryText(
        text: title,
        fontSize: 16.sp,
        fontWeight: FontWeight.w400,
      ),
      subtitle: PrimaryText(
        text: subtitle,
        fontSize: 14.sp,
        fontWeight: FontWeight.w400,
        color: AppColors.secondary,
      ),
      value: value,
      onChanged: onChanged,
      activeColor:Colors.white,
      activeTrackColor: AppColors.primary,
      inactiveThumbColor:Colors.white,
      inactiveTrackColor:Color(0xFF9BA4B0),
      trackOutlineColor: MaterialStateProperty.all(Colors.transparent),
    );
  }
  }

