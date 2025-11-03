import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:get/get.dart';
import '../../../../../core/common/widgets/custom_dialog_box.dart';
import '../../../../../core/common/widgets/custom_floting_actions_button.dart';
import '../../../../../core/common/widgets/primary_text.dart';
import '../../../../../core/helper/time_helper.dart';
import '../../../../../core/utils/constants/app_colors.dart';
import '../../../../../core/utils/constants/icon_path.dart';
import '../../../../../routes/app_routes.dart';
import '../../../my_plans/presentations/widgets/my_plan_dialogbox.dart';
import '../../controllers/all_event_controllers.dart';
import '../../models/participant_model.dart';
import '../widgets/event_image_helper.dart';
import '../widgets/StatusChip.dart';
import '../../../presentations/widgets/custom_container_button.dart';
import '../widgets/participant_avatars.dart';

class EventScreen extends StatelessWidget {
  final AllEventController controller = Get.find<AllEventController>();

  EventScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      floatingActionButton: CustomFlotingActionButton(),
      body: Obx(() {
        if (controller.allEventLoading.value.isLoading) {
          return Center(child: SpinKitCircle(color: AppColors.primary));
        }
        final data = controller.allEventModel.value.data?.events ?? [];
        if (data.isEmpty) {
          return Center(child: Text("No Plans found"));
        }
        return ListView.builder(
          itemCount: data.length,
          itemBuilder: (context, index) {
            final plan = data[index];
            return GestureDetector(
              onTap: () {
                AppRouter.route.pushNamed(
                  RoutePath.allEventDetailsScreen,
                  extra: plan.id,
                );
              },
              child: Card(
                elevation: 0,
                color: Color(0xFFF3F3F3),
                margin: EdgeInsets.all(8),
                child: Padding(
                  padding: EdgeInsets.all(12.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      PrimaryText(
                        text: plan.title ?? "Unknown",
                        fontSize: 20.sp,
                        fontWeight: FontWeight.w500,
                      ),
                      PrimaryText(
                        text: "Hosted by ${plan.host?.fullName ?? "Unknown"}",
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w400,
                        color: AppColors.textSecondary,
                      ),
                      SizedBox(height: 6),
                      Row(
                        children: [
                          Image.asset(
                            EventImageHelper.getEventImage(
                              plan.eventType ?? "Unknown",
                            ),
                            height: 22.h,
                            width: 22.w,
                          ),
                          SizedBox(width: 8.w),
                          Text(
                            EventImageHelper.getEventName(
                              plan.eventType ?? "Unknown",
                            ),
                            style: TextStyle(
                              color: AppColors.textSecondary,
                              fontSize: 14.sp,
                            ),
                          ),
                          SizedBox(width: 16.w),
                          StatusChip(status: plan.me?.rsvpStatus ?? "Unknown"),
                        ],
                      ),
                      SizedBox(height: 16.h),
                      Row(
                        children: [
                          Image(
                            image: AssetImage(IconPath.calenderIcon),
                            height: 18.h,
                            width: 18.h,
                          ),
                          SizedBox(width: 5),
                          Text(
                            "${TimeHelper.formatDateToReadable(plan.startDate.toString())}  •  ${TimeHelper.formatTimeTo12Hour(plan.startTime.toString())}",
                            style: TextStyle(
                              color: AppColors.textSecondary,
                              fontSize: 14.sp,
                            ),
                          ),
                          SizedBox(width: 40.w),
                          Expanded(
                            child: ParticipantAvatars(
                              participants: (plan.participants ?? [])
                                  .map(
                                    (p) => Participant(
                                      name: p.fullName ?? "Unknown",
                                      imageUrl: p.avatar ?? "",
                                    ),
                                  )
                                  .take(3)
                                  .toList(),
                              extraCount:
                                  (plan.participants != null &&
                                      plan.participants!.length > 3)
                                  ? plan.participants!.length - 3
                                  : 0,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 8.h),
                      Row(
                        children: [
                          Image(
                            image: AssetImage(IconPath.locationsIcon),
                            height: 18.h,
                            width: 18.w,
                          ),
                          SizedBox(width: 5.w),
                          Text(
                            plan.placeName ?? "Unknown",
                            style: TextStyle(
                              color: AppColors.textSecondary,
                              fontSize: 14.sp,
                            ),
                          ),
                        ],
                      ),

                      SizedBox(height: 10),
                      //====================== button ======================
                      //====================== pending ======================
                      if (plan.me?.rsvpStatus == "pending")
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            Expanded(
                              child: CustomContainerButton(
                                width: MediaQuery.of(context).size.width,
                                text: "Accept",
                                backgroundColor: AppColors.primary,
                                textColor: Colors.white,
                                borderRadius: 50,
                                onTap: () {
                                  controller.acceptAndCancel(
                                    plan.id ?? "",
                                    false,
                                    true,
                                  );
                                },
                              ),
                            ),
                            SizedBox(width: 12.w),
                            Expanded(
                              child: CustomContainerButton(
                                width: MediaQuery.of(context).size.width,
                                text: "Decline",
                                backgroundColor: Colors.white,
                                textColor: Colors.red,
                                borderColor: Colors.red,
                                borderWidth: 1,
                                borderRadius: 50,
                                onTap: () {
                                  showDialog(
                                    context: context,
                                    builder: (context) => CustomDialogBox(
                                      leftButtonText: "Yes",
                                      rightButtonText: "No",
                                      title:
                                          "Remove yourself from the invite list?",
                                      image: Image(
                                        image: AssetImage(IconPath.fcqIcon),
                                        height: 24.h,
                                        width: 24.h,
                                      ),
                                      onPressed: () {
                                        controller.acceptAndCancel(
                                          plan.id ?? "",
                                          false,
                                          false,
                                        );
                                      },
                                      description: '',
                                    ),
                                  );
                                },
                              ),
                            ),
                          ],
                        ),
                      //========  cancelled =============
                      if (plan.me?.rsvpStatus == "cancelled")
                        CustomContainerButton(
                          width: MediaQuery.of(context).size.width,
                          text: "Rejoin Again",
                          backgroundColor: AppColors.primary,
                          textColor: Colors.white,
                          borderColor: AppColors.primary,
                          borderWidth: 1,
                          borderRadius: 50,
                          onTap: () {
                            controller.rejoin(plan.id ?? "");
                          },
                        ),
                      //========  accepted =============
                      if (plan.me?.rsvpStatus == "accepted")
                        CustomContainerButton(
                          width: MediaQuery.of(context).size.width,
                          text: "Not going",
                          backgroundColor: Colors.white,
                          textColor: AppColors.primary,
                          borderColor: AppColors.primary,
                          borderWidth: 1,
                          borderRadius: 50,
                          onTap: () {
                            showDialog(
                              context: context,
                              builder: (context) => MyplanDialogBox(
                                title: "How do you want to cancel?",
                                subTitle:
                                "Others will see you’ve opted out.",
                                description:
                                "Don’t worry! No one will know you’ve cancelled unless everyone else does too. But heads up! If others don’t, you’re still expected to go.",
                                image: Image(
                                  image: AssetImage(IconPath.fcqIcon),
                                  height: 24.h,
                                  width: 24.h,
                                ),
                                firstButtonText: "Cancel",
                                secondButtonText: "OK",
                                onFirstPressed: () {
                                  Navigator.of(
                                    context,
                                  ).pop(); // Cancel action
                                },
                                onSecondPressed: () {
                                  print("OK pressed");
                                  Navigator.of(context).pop();
                                },
                              ),
                            );
                          },
                        ),
                      //========  past =============
                      if (plan.me?.rsvpStatus == "past")
                        CustomContainerButton(
                          text: "See Details",
                          backgroundColor: Colors.white,
                          textColor: AppColors.primary,
                          borderColor: AppColors.primary,
                          borderWidth: 1,
                          borderRadius: 50,
                          onTap: () {
                            print("Declined pressed");
                          },
                        ),
                      //========  active =============
                      if (plan.me?.rsvpStatus == "active")
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            Expanded(
                              child: CustomContainerButton(
                                width: MediaQuery.of(context).size.width,
                                text: "Edit",
                                backgroundColor: AppColors.primary,
                                textColor: Colors.white,
                                borderRadius: 50,
                                onTap: () {
                                  AppRouter.route.pushNamed(
                                    RoutePath.myPlanEditScreen,
                                  );
                                },
                              ),
                            ),
                            SizedBox(width: 12.w),
                            Expanded(
                              child: CustomContainerButton(
                                width: MediaQuery.of(context).size.width,
                                text: "Not going",
                                backgroundColor: Colors.white,
                                textColor: Colors.red,
                                borderColor: Colors.red,
                                borderWidth: 1,
                                borderRadius: 50,
                                onTap: () {
                                  showDialog(
                                    context: context,
                                    builder: (context) => MyplanDialogBox(
                                      title: "How do you want to cancel?",
                                      subTitle:
                                          "Others will see you’ve opted out.",
                                      description:
                                          "Don’t worry! No one will know you’ve cancelled unless everyone else does too. But heads up! If others don’t, you’re still expected to go.",
                                      image: Image(
                                        image: AssetImage(IconPath.fcqIcon),
                                        height: 24.h,
                                        width: 24.h,
                                      ),
                                      firstButtonText: "Cancel",
                                      secondButtonText: "OK",
                                      onFirstPressed: () {
                                        controller.acceptAndCancel(
                                          plan.id ?? "",
                                          false,
                                          false,
                                        );
                                      },
                                      onSecondPressed: () {
                                        controller.acceptAndCancel(
                                          plan.id ?? "",
                                          true,
                                          false,
                                        );
                                      },
                                    ),
                                  );
                                },
                              ),
                            ),
                          ],
                        ),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      }),
    );
  }
}
