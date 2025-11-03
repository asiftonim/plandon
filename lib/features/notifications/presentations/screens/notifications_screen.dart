import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:get/get.dart';
import '../../../../core/common/widgets/primary_text.dart';
import '../../../../core/helper/time_helper.dart';
import '../../../../core/utils/constants/app_colors.dart';
import '../../../../core/utils/constants/icon_path.dart';
import '../../controller/notification_controller.dart';
import '../widgets/report_mistake_dilog box.dart';

class NotificationsScreen extends StatelessWidget {
  NotificationsScreen({super.key});
  final NotificationController notificationController =
      Get.find<NotificationController>();

  @override
  Widget build(BuildContext context) {
    notificationController.getNotification();
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        surfaceTintColor: Colors.transparent,
        backgroundColor: Colors.white,
        centerTitle: true,
        title: PrimaryText(
          text: "Notifications",
          fontSize: 20.sp,
          fontWeight: FontWeight.w500,
        ),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.0.h, vertical: 30.w),
        child: Obx(() {
          if (notificationController.profileLoading.value.isLoading) {
            return Center(
              child: Center(child: SpinKitCircle(color: AppColors.primary)),
            );
          }
          final notifications =
              notificationController.notificationModel.value.data ?? [];
          return Column(
            children: [
              Expanded(
                child: ListView.builder(
                  itemCount: notifications.length,
                  itemBuilder: (context, index) {
                    final notification = notifications[index];
                    return Container(
                      margin: EdgeInsets.only(bottom: 12.h),
                      width: MediaQuery.of(context).size.width,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8.r),
                        border: Border.all(color: Colors.grey, width: 1),
                      ),
                      child: Padding(
                        padding: EdgeInsets.all(8.0.w),
                        child: Column(
                          children: [
                            Row(
                              children: [
                                if (notification.type == "invite" ||
                                    notification.type == "contact_request" ||
                                    notification.type == "contact_accept")
                                  CircleAvatar(
                                    radius: 20,
                                    backgroundImage: NetworkImage(
                                      notification.sender?.avatar ?? "",
                                    ),
                                  ),
                                if (notification.type == "third_strike" ||
                                    notification.type == "second_strike" ||
                                    notification.type == "first_strike" ||
                                    notification.type == "report_update" ||
                                    notification.type ==
                                        "system_announcement" ||
                                    notification.type == "plan_updated")
                                  CircleAvatar(
                                    radius: 20,
                                    backgroundImage: AssetImage(
                                      IconPath.reportIcon,
                                    ),
                                  ),
                                if (notification.type == "plan_cancelled")
                                  CircleAvatar(
                                    radius: 20,
                                    backgroundImage: AssetImage(
                                      IconPath.cancelCalender,
                                    ),
                                  ),
                                if (notification.type == "plan_reminder")
                                  CircleAvatar(
                                    radius: 20,
                                    backgroundImage: AssetImage(
                                      IconPath.cancelCalender,
                                    ),
                                  ),

                                SizedBox(width: 8.w),
                                Flexible(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        notification.title ?? "",
                                        maxLines: 1,
                                        style: TextStyle(
                                          fontSize: 14.sp,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                      Text(
                                        notification.body ?? "",
                                        maxLines: 1,
                                        style: TextStyle(
                                          fontSize: 12.sp,
                                          fontWeight: FontWeight.w400,
                                          color: Colors.grey,
                                        ),
                                      ),
                                      SizedBox(height: 10.h),
                                    ],
                                  ),
                                ),
                                SizedBox(width: 8.w),
                                Text(
                                  TimeHelper.timeAgo(
                                    notification.createdAt ?? DateTime.now(),
                                  ),
                                  style: TextStyle(
                                    fontSize: 12.sp,
                                    fontWeight: FontWeight.w400,
                                    color: Colors.grey,
                                  ),
                                ),
                              ],
                            ),
                            if (notification.type == "invite" ||
                                notification.type == "plan_reminder")
                              Padding(
                                padding: EdgeInsets.symmetric(
                                  horizontal: 40.0.w,
                                ),
                                child: Row(
                                  children: [
                                    GestureDetector(
                                      child: Container(
                                        height: 32.h,
                                        width: 145.w,
                                        decoration: BoxDecoration(
                                          color: Colors.white,
                                          borderRadius: BorderRadius.circular(
                                            99.r,
                                          ),
                                          border: Border.all(
                                            color: Colors.blue,
                                          ),
                                        ),
                                        child: Center(
                                          child: Text(
                                            "See Details",
                                            style: TextStyle(
                                              fontSize: 14.sp,
                                              fontWeight: FontWeight.w500,
                                              color: Colors.blue,
                                            ),
                                          ),
                                        ),
                                      ),
                                      onTap: () {},
                                    ),
                                  ],
                                ),
                              ),

                            if (notification.type == "first_strike" ||
                                notification.type == "second_strike" ||
                                notification.type == "third_strike" ||
                                notification.type == "report_update")
                              Padding(
                                padding: EdgeInsets.symmetric(
                                  horizontal: 40.0.w,
                                ),
                                child: Row(
                                  children: [
                                    GestureDetector(
                                      child: Container(
                                        height: 32.h,
                                        width: 145.w,
                                        decoration: BoxDecoration(
                                          color: Colors.white,
                                          borderRadius: BorderRadius.circular(
                                            99.r,
                                          ),
                                          border: Border.all(
                                            color: Colors.blue,
                                          ),
                                        ),
                                        child: Center(
                                          child: Text(
                                            "Report a mistake",
                                            style: TextStyle(
                                              fontSize: 14.sp,
                                              fontWeight: FontWeight.w500,
                                              color: Colors.blue,
                                            ),
                                          ),
                                        ),
                                      ),
                                      onTap: () {
                                        TextEditingController controller =
                                            TextEditingController();
                                        showDialog(
                                          context: context,
                                          builder: (context) {
                                            return ReportMistackDialogBox(
                                              controller: controller,
                                              title:
                                                  "Tell us why this was a mistake.",
                                              imageUrl:
                                                  "https://via.placeholder.com/100",
                                              buttonText: "Send",
                                              onSubmit: (value) {},
                                            );
                                          },
                                        );
                                      },
                                    ),
                                  ],
                                ),
                              ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          );
        }),
      ),
    );
  }
}
