import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../../core/common/widgets/primary_text.dart';
import '../../../../core/utils/constants/app_colors.dart';
import '../../controllers/privacy_and_consnt_controller.dart';
class PrivacyAmdConsent extends StatelessWidget {
   PrivacyAmdConsent({super.key});

   final PrivacyAndConstController controller = Get.find<PrivacyAndConstController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Colors.white,
          surfaceTintColor: Colors.transparent,
          title:PrimaryText(text: "Privacy & Consent",
            fontSize: 20,
            fontWeight: FontWeight.w500,
          )),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Obx(
              () => ListView(
            children: [
              _buildSwitchTile(
                title: "Location Sharing",
                subtitle: "Share your location while using the app",
                value: controller.locationSharing.value,
                onChanged: (val) => controller.locationSharing.value = val,
              ),
              _buildSwitchTile(
                title: "Personalized Ads",
                subtitle: "Allow Plandoon to use your data to personalize ads",
                value: controller.personalizedAds.value,
                onChanged: (val) => controller.personalizedAds.value = val,
              ),
              _buildSwitchTile(
                title: "Search by phone number",
                subtitle: "Allow others to find you using your phone number.",
                value: controller.searchByPhone.value,
                onChanged: (val) => controller.searchByPhone.value = val,
              ),
              _buildSwitchTile(
                title: "Search by email address",
                subtitle: "Allow others to find you using your email.",
                value: controller.searchByEmail.value,
                onChanged: (val) => controller.searchByEmail.value = val,
              ),
              _buildSwitchTile(
                title: "Invisible in search",
                subtitle:
                "Others won’t be able to find or add you by searching. You can still search for and add them.",
                value: controller.invisibleInSearch.value,
                onChanged: (val) => controller.invisibleInSearch.value = val,
              ),
              _buildSwitchTile(
                title: "Only allow invites from contacts",
                subtitle:
                "When turned on, only people in your contacts can invite you to plans.",
                value: controller.onlyInvitesFromContacts.value,
                onChanged: (val) =>
                controller.onlyInvitesFromContacts.value = val,
              ),SizedBox(height: 50.h,),
          RichText(
            textAlign: TextAlign.center,
            text: TextSpan(
              style:  TextStyle(
                fontSize: 12.sp,
                color: AppColors.secondary,
              ),
              children: [
                const TextSpan(text: "Learn more about how we handle your data in our  "),
                TextSpan(
                  text: "Privacy Policy",
                  style: TextStyle(
                    fontWeight: FontWeight.w400,
                    color: AppColors.primary,
                    fontSize: 12.sp,
                  ),
                ),
                TextSpan(text: "and see our",
                  style: TextStyle(
                    color: AppColors.secondary,
                  )
                ),
                TextSpan(text: "Terms & Conditions.",
                    style: TextStyle(
                      color: AppColors.primary,
                    )
                ),
              ],
            ),)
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
         maxLines: 3,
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

