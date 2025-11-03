import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import '../../../../../core/common/widgets/custom_text_field.dart';
import '../../../../../core/common/widgets/primary_text.dart';
import '../../../../../core/utils/constants/app_colors.dart';
import '../../../../../core/utils/constants/icon_path.dart';
import '../../../my_plans/edit/controllers/auto_cancel_counter_controller.dart';
import '../../../my_plans/edit/controllers/invite_user_controller.dart';
import '../../../presentations/widgets/custom_container_button.dart';
import '../../controllers/create_plan_date_time_picker_controller.dart';

class CreatePlansScreens extends StatelessWidget {
  CreatePlansScreens({super.key});
  final CreatePlanDateTimeController creatPlanDatetimecontroller =
      Get.find<CreatePlanDateTimeController>();
  final InviteUserController inviteUserController =
      Get.find<InviteUserController>();
  final AutoCancleCounterController counterController =
      Get.find<AutoCancleCounterController>();
  final formKey = GlobalKey<FormState>();




  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        surfaceTintColor: Colors.transparent,
        backgroundColor: Colors.white,
        centerTitle: true,
        title: PrimaryText(
          text: "New plan/event",
          fontSize: 20.sp,
          fontWeight: FontWeight.w500,
        ),
      ),
      body: Form(
        key: formKey,
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.0.w),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 32.h),
                PrimaryText(
                  text: "Event name",
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w400,
                ),
                SizedBox(height: 12.h),
                CustomTextField(
                  borderColor: AppColors.primary,
                  hintText: "  Enter Event name",
                  controller: creatPlanDatetimecontroller.eventNameController,
                ),
                SizedBox(height: 32.h),
                PrimaryText(
                  text: "Short description",
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w400,
                ),
                SizedBox(height: 10),
                CustomTextField(
                  hintText: "  Write a short description",
                  controller: creatPlanDatetimecontroller.discriptionController,
                  fillColor: AppColors.cardBackground,
                  maxLines: 4,
                ),
                SizedBox(height: 32.h),
                PrimaryText(
                  text: "Date and time",
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w400,
                ),
                SizedBox(height: 12.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Time
                    Container(
                      decoration: BoxDecoration(
                        color: const Color(0xFFF3F3F3),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Padding(
                        padding: EdgeInsets.symmetric(
                          vertical: 10.0.h,
                          horizontal: 20.w,
                        ),
                        child: Row(
                          children: [
                            Obx(
                              () => PrimaryText(
                                text: creatPlanDatetimecontroller.formattedTime,
                                fontSize: 14.sp,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                            SizedBox(width: 30.w),
                            GestureDetector(
                              onTap: () =>
                                  creatPlanDatetimecontroller.pickTime(context),
                              child: Image(
                                image: AssetImage(IconPath.clockIcon),
                                height: 18.h,
                                width: 18.h,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    // Date
                    Container(
                      decoration: BoxDecoration(
                        color: const Color(0xFFF3F3F3),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Padding(
                        padding: EdgeInsets.symmetric(
                          vertical: 10.0.h,
                          horizontal: 20.w,
                        ),
                        child: Row(
                          children: [
                            Obx(
                              () => PrimaryText(
                                text: creatPlanDatetimecontroller.formattedDate,
                                fontSize: 14.sp,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                            SizedBox(width: 30.w),
                            GestureDetector(
                              onTap: () =>
                                  creatPlanDatetimecontroller.pickDate(context),
                              child: Image(
                                image: AssetImage(IconPath.calenderIcon),
                                height: 18.h,
                                width: 18.h,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 32.h),
                PrimaryText(
                  text: "Where",
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w400,
                ),
                SizedBox(height: 8.h),
                CustomTextField(
                  hintText: "  Write place name",
                  controller: creatPlanDatetimecontroller.placeNameController,
                  fillColor: AppColors.cardBackground,
                ),
                SizedBox(height: 22.h),
                PrimaryText(
                  text: "Location",
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w400,
                ),
                SizedBox(height: 12.h),
                Padding(
                  padding: EdgeInsets.all(0.0),
                  child: Column(
                    children: [
                      CustomTextField(
                        controller: creatPlanDatetimecontroller.searchController,
                        onChanged: creatPlanDatetimecontroller.searchLocation,
                        hintText: 'Search location',
                        fillColor: AppColors.cardBackground,
                      ),
                      ///========================== Suggestion List ============================
                      Obx(() {
                        if (creatPlanDatetimecontroller.predictions.isEmpty) {
                          return const SizedBox.shrink();
                        }
                        return Container(
                          height: 200.h,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(20.r),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black12,
                                blurRadius: 5,
                                offset: const Offset(0, 2),
                              ),
                            ],
                          ),
                          child: ListView.builder(
                            itemCount: creatPlanDatetimecontroller.predictions.length,
                            itemBuilder: (context, index) {
                              final prediction = creatPlanDatetimecontroller.predictions[index];
                              return ListTile(
                                title: Text(prediction.description ?? ""),
                                onTap: () => creatPlanDatetimecontroller.selectPlace(
                                  prediction.placeId!,
                                  prediction.description ?? "",
                                ),
                              );
                            },
                          ),
                        );
                      }),
                    ],
                  ),
                ),SizedBox(height: 8.h,),
                ///=================================== Google Map container =============================
                Obx(() {
                  return Container(
                    height: 150.h,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10.r),
                      border: Border.all(
                        color: AppColors.textFormFieldBorder,
                        width: 2,
                      ),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(10.r),
                      child: GoogleMap(
                        onMapCreated: (mapController) =>
                        creatPlanDatetimecontroller.mapController = mapController,
                        initialCameraPosition: const CameraPosition(
                          target: LatLng(23.8103, 90.4125), // Dhaka
                          zoom: 14,
                        ),
                        markers: creatPlanDatetimecontroller.selectedMarker.value != null
                            ? {creatPlanDatetimecontroller.selectedMarker.value!}
                            : <Marker>{},
                      ),
                    ),
                  );

                }),
                SizedBox(height: 32.h),
                PrimaryText(
                  text: "Plan type",
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w400,
                ),
                SizedBox(height: 12.h),
                Obx(() {
                  return Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: List.generate(
                      creatPlanDatetimecontroller.items.length,
                      (index) {
                        final item = creatPlanDatetimecontroller.items[index];
                        final selected = item["isSelected"] as bool;
                        return GestureDetector(
                          onTap: () =>
                              creatPlanDatetimecontroller.selectItem(index),
                          child: Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 5.h,
                            ),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(99),
                              color: selected
                                  ? AppColors.primary
                                  : Colors.white,
                              border: Border.all(color: AppColors.primary),
                            ),
                            child: PrimaryText(
                              text: item["title"] as String,
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w500,
                              color: selected
                                  ? Colors.white
                                  : AppColors.primary,
                            ),
                          ),
                        );
                      },
                    ),
                  );
                }),
                SizedBox(height: 32.h),
                PrimaryText(
                  text: "Invite people",
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w400,
                ),
                SizedBox(height: 12.h),
                CustomTextField(
                  hintText: "  Search by username, number or email",
                  controller: creatPlanDatetimecontroller.searchPeopleController,
                  fillColor: AppColors.cardBackground,
                  maxLines: 1,
                  suffixIcon: Image(
                    image: AssetImage(IconPath.search),
                    height: 20.h,
                    width: 20.w,
                  ),
                  onChanged: (value) {
                    inviteUserController.filterUsers(value);
                  },
                ),

                Obx(() {
                  if (creatPlanDatetimecontroller.searchPeopleText.value.isEmpty) {
                    return SizedBox.shrink();
                  }

                  final contacts = inviteUserController.filteredContacts;
                  final others = inviteUserController.filteredOthers;

                  if (contacts.isEmpty && others.isEmpty) {
                    return Container(
                      margin: EdgeInsets.symmetric(vertical: 6.h),
                      padding: EdgeInsets.all(20.0),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey.withOpacity(0.3),
                            spreadRadius: 2,
                            blurRadius: 5,
                            offset: Offset(0, 3),
                          ),
                        ],
                      ),
                      child: Center(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            PrimaryText(
                              text: "No user found",
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w500,
                              color: AppColors.secondary
                            ),
                            Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(50.r),
                                color: AppColors.primary,
                              ),
                              child: Padding(
                                padding: const EdgeInsets.all(9.0),
                                child: Row(
                                  children: [
                                    PrimaryText(text: "Invite to plandoon",
                                      fontSize: 12.sp,
                                      fontWeight: FontWeight.w400,
                                      color: Colors.white,
                                    ),SizedBox(width: 10.w,),
                                    Image(
                                      image: AssetImage(IconPath.inviteIcon,),
                                      height: 16.h,
                                      width: 16.h,
                                    ),
                                  ],
                                ),
                              ),
                            )
                          ],
                        ),
                      ),
                    );
                  }

                  return Container(
                    margin: EdgeInsets.symmetric(vertical: 6.h, horizontal: 0),
                    padding: EdgeInsets.all(20.0),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.3),
                          spreadRadius: 2,
                          blurRadius: 5,
                          offset: Offset(0, 3),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (contacts.isNotEmpty) ...[
                          PrimaryText(
                            text: "In your contacts",
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w500,
                            color: AppColors.secondary,
                          ),
                          Divider(color: Colors.grey.withOpacity(0.5)),
                          SizedBox(height: 10.h),
                          Column(
                            children: List.generate(contacts.length, (index) {
                              final user = contacts[index];
                              return Padding(
                                padding: EdgeInsets.symmetric(vertical: 4.h),
                                child: GestureDetector(
                                  onTap: () => inviteUserController.addUserToSelected(user),
                                  child: Row(
                                    children: [
                                      CircleAvatar(
                                        radius: 24,
                                        backgroundImage: NetworkImage(user.imageUrl),
                                      ),
                                      SizedBox(width: 12.w),
                                      Expanded(
                                        child: PrimaryText(
                                          text: user.name,
                                          fontSize: 18.sp,
                                          fontWeight: FontWeight.w400,
                                          color: AppColors.secondary,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            }),
                          ),
                          SizedBox(height: 12.h),
                        ],

                        if (others.isNotEmpty) ...[
                          PrimaryText(
                            text: "Other people on Plandoon",
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w500,
                            color: AppColors.secondary,
                          ),
                          Divider(color: Colors.grey.withOpacity(0.5)),
                          SizedBox(height: 8.h),
                          Column(
                            children: List.generate(others.length, (index) {
                              final user = others[index];
                              return Padding(
                                padding: EdgeInsets.symmetric(vertical: 4.h),
                                child: GestureDetector(
                                  onTap: () => inviteUserController.addUserToSelected(user),
                                  child: Row(
                                    children: [
                                      CircleAvatar(
                                        radius: 24,
                                        backgroundImage: NetworkImage(user.imageUrl),
                                      ),
                                      SizedBox(width: 12.w),
                                      Expanded(
                                        child: PrimaryText(
                                          text: user.name,
                                          fontSize: 18.sp,
                                          fontWeight: FontWeight.w400,
                                          color: AppColors.secondary,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            }),
                          ),
                        ],
                      ],
                    ),
                  );
                }),

                Obx(() {
                  return ListView.builder(
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    itemCount: inviteUserController.selectedUsers.length,
                    itemBuilder: (context, index) {
                      final user = inviteUserController.selectedUsers[index];
                      return ListTile(
                        contentPadding: EdgeInsets.symmetric(vertical: 8.h),
                        leading: CircleAvatar(
                          radius: 28,
                          backgroundImage: NetworkImage(user.imageUrl),
                        ),
                        title: PrimaryText(
                          text: user.name,
                          fontSize: 18.sp,
                          fontWeight: FontWeight.w400,
                          color: AppColors.textSecondary,
                        ),
                        trailing: IconButton(
                          icon: Icon(Icons.remove, color: Colors.red, size: 28),
                          onPressed: () => inviteUserController.removeUserFromSelected(index),
                        ),
                      );
                    },
                  );
                }),

                SizedBox(height: 20.h),
                PrimaryText(
                  text: "Add another host",
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w400,
                ),
                SizedBox(height: 12.h),
                CustomTextField(
                  onChanged: (value) {
                    inviteUserController.filterHosts(value);
                  },
                  hintText: "  Search by username, number or email",
                  controller: creatPlanDatetimecontroller.searchHostController,
                  fillColor: AppColors.cardBackground,
                  suffixIcon: Image(
                    image: AssetImage(IconPath.search),
                    height: 20.h,
                    width: 20.w,
                  ),
                ),
                Obx(() {
                  // host search এর reactive variable
                  final searchText = creatPlanDatetimecontroller.searchHostText.value;

                  if (searchText.isEmpty) return SizedBox.shrink();

                  final contacts = inviteUserController.filteredContactsForHost;
                  final others = inviteUserController.filteredOthersForHost;

                  return Container(
                    margin: EdgeInsets.symmetric(vertical: 6.h),
                    padding: EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.3),
                          spreadRadius: 2,
                          blurRadius: 5,
                          offset: Offset(0, 3),
                        ),
                      ],
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (contacts.isNotEmpty) ...[
                          Column(
                            children: contacts.map((user) => GestureDetector(
                              onTap: () => inviteUserController.setHost(user),
                              child: Padding(
                                padding: const EdgeInsets.symmetric(vertical: 8.0),
                                child: GestureDetector(
                                  onTap: (){
                                    inviteUserController.setHost(user);
                                  },
                                  child: Row(
                                    children: [
                                      CircleAvatar(backgroundImage: NetworkImage(user.imageUrl),radius: 24,),
                                      SizedBox(width: 12.w),
                                      Expanded(child: PrimaryText(text: user.name,
                                        fontSize: 18.sp,
                                        fontWeight: FontWeight.w400,
                                        color: AppColors.secondary,
                                      )),
                                    ],
                                  ),
                                ),
                              ),
                            )).toList(),
                          ),
                        ],
                        if (others.isNotEmpty) ...[

                        ]
                      ],
                    ),
                  );
                }),



                SizedBox(height: 12.h),
                Obx(() {
                  final host = inviteUserController.selectedHost.value;
                  if (host == null) return SizedBox.shrink(); // কোনো host select করা হয়নি

                  return ListTile(
                    contentPadding: EdgeInsets.symmetric(vertical: 8.h),
                    leading: CircleAvatar(
                      radius: 28,
                      backgroundImage: NetworkImage(host.imageUrl),
                    ),
                    title: PrimaryText(
                      text: host.name,
                      fontSize: 18.sp,
                      fontWeight: FontWeight.w400,
                      color: AppColors.textSecondary,
                    ),
                    trailing: IconButton(
                      icon: Icon(Icons.remove, color: Colors.red, size: 28),
                      onPressed: () {
                        inviteUserController.removeHost(); // host remove
                        inviteUserController.selectedUsers.remove(host); // selectedUsers থেকে remove
                      },
                    ),
                  );
                }),

                SizedBox(height: 20.h),
                PrimaryText(
                  text: "Auto-cancel Threshold",
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w400,
                ),
                SizedBox(height: 12.h),
                Container(
                  height: 52.h,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    color: Color(0xFFF8F8F8),
                  ),
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 10.w),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Obx(
                          () => PrimaryText(
                            text: " ${counterController.count.value}",
                            color: AppColors.textSecondary,
                          ),
                        ), // reactive
                        Column(
                          children: [
                            GestureDetector(
                              onTap: counterController.increment,
                              child: Icon(Icons.arrow_drop_up, size: 25.sp),
                            ),
                            SizedBox(height: 0),
                            GestureDetector(
                              onTap: counterController.decrement,
                              child: Icon(
                                Icons.arrow_drop_down_sharp,
                                size: 25.sp,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: 12.h),
                PrimaryText(
                  text: "Cancel if at least [5] people select Not Going",
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w400,
                  color: AppColors.textSecondary,
                ),
                SizedBox(height: 36.h),
                Obx(
                  () => CustomContainerButton(
                    isLoading: creatPlanDatetimecontroller
                        .createPlanStatus
                        .value
                        .isLoading,
                    height: 48.h,
                    onTap: () {
                      if (formKey.currentState!.validate()) {
                        creatPlanDatetimecontroller.createPlan();
                      }
                    },
                    text: "Create Plan",
                    backgroundColor: AppColors.primary,
                    textColor: Colors.white,
                  ),
                ),
                SizedBox(height: 22.h),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
