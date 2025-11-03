import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../../../core/common/widgets/custom_floting_actions_button.dart';
import '../../../../../core/common/widgets/primary_text.dart';
import '../../../../../core/utils/constants/app_colors.dart';
import '../../../../../core/utils/constants/icon_path.dart';
import '../../../../../routes/app_routes.dart';
import '../../../all/models/event_model.dart';
import '../../../all/models/participant_model.dart';
import '../../../all/presentations/widgets/StatusChip.dart';
import '../../../all/presentations/widgets/event_image_helper.dart';
import '../../../all/presentations/widgets/participant_avatars.dart';
import '../../../presentations/widgets/custom_container_button.dart';
import '../../controllers/my_plants_event_controllers.dart';
import '../widgets/my_plan_dialogbox.dart';

class MyPlantsScreens extends StatelessWidget {
  MyPlantsScreens({super.key});
  final MyEventController controller = Get.find<MyEventController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      floatingActionButton: CustomFlotingActionButton(),
      body: Obx(() {
        return ListView.builder(
          itemCount: controller.events.length,
          itemBuilder: (context, index) {
            final EventModel event = controller.events[index];
            return GestureDetector(
              onTap: () {
                AppRouter.route.pushNamed(
                  RoutePath.myPlansEventDetailsScreen,
                  extra: event,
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
                        text: event.title,
                        fontSize: 20.sp,
                        fontWeight: FontWeight.w500,
                      ),
                      PrimaryText(
                        text: "Hosted by ${event.host}",
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w400,
                        color: AppColors.textSecondary,
                      ),
                      SizedBox(height: 6.h),
                      Row(
                        children: [
                          Image.asset(
                            EventImageHelper.getEventImage(event.eventType),
                            height: 22.h,
                            width: 22.w,
                          ),
                          SizedBox(width: 8.w),
                          Text(
                            event.eventType,
                            style: TextStyle(
                              color: AppColors.textSecondary,
                              fontSize: 14.sp,
                            ),
                          ),
                          SizedBox(width: 16.w),
                          StatusChip(status: event.status),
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
                          SizedBox(width: 5.w),
                          Text(
                            event.date,
                            style: TextStyle(
                              color: AppColors.textSecondary,
                              fontSize: 14.sp,
                            ),
                          ),
                          SizedBox(width: 54.w),
                          Expanded(
                            child: ParticipantAvatars(
                              participants: [
                                Participant(
                                  name: "Asif",
                                  imageUrl:
                                      "https://randomuser.me/api/portraits/men/1.jpg",
                                ),
                                Participant(
                                  name: "Tonim",
                                  imageUrl:
                                      "https://randomuser.me/api/portraits/men/2.jpg",
                                ),
                                Participant(
                                  name: "Rana",
                                  imageUrl:
                                      "https://randomuser.me/api/portraits/men/3.jpg",
                                ),
                              ],
                              extraCount: 15,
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
                            event.location,
                            style: TextStyle(
                              color: AppColors.textSecondary,
                              fontSize: 14.sp,
                            ),
                          ),
                        ],
                      ),

                      SizedBox(height: 10.h),

                      // Buttons
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          Expanded(
                            child: CustomContainerButton(
                              width: MediaQuery.of(context).size.width,
                              text: "Edit",
                              backgroundColor: AppColors.primary,
                              textColor: Colors.white,
                              borderRadius: 50.r,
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
                              borderRadius: 50.r,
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
