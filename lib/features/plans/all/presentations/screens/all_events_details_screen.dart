import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:get/get.dart';
import '../../../../../core/common/widgets/custom_action_menu.dart';
import '../../../../../core/common/widgets/primary_text.dart';
import '../../../../../core/helper/time_helper.dart';
import '../../../../../core/utils/constants/app_colors.dart';
import '../../../../../core/utils/constants/icon_path.dart';
import '../../../../../core/utils/constants/image_path.dart';
import '../../../presentations/widgets/custom_container_button.dart';
import '../../controllers/details_screen_controller.dart';
import '../widgets/event_image_helper.dart';
import '../widgets/participant_list_card.dart';

class AllEventDetailsScreen extends StatelessWidget {
  String? eventId;

  AllEventDetailsScreen({super.key, required this.eventId});

  final DetailsScreenController detailsScreenController = Get.find<DetailsScreenController>();

  @override
  Widget build(BuildContext context) {
    detailsScreenController.getSingleEvent(eventId!);
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        surfaceTintColor: Colors.transparent,

        actions: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: GestureDetector(
              onTap: () {
                CustomActionMenu.show(context);
              },
              child: Icon(Icons.more_vert),
            ),
          ),
        ],
        centerTitle: true,
        title: PrimaryText(
          text: "Plan Details",
          fontSize: 20.sp,
          fontWeight: FontWeight.w500,
        ),
        backgroundColor: Colors.white,
      ),
      body: Obx(() {
        final event = detailsScreenController.singleEventModel.value.data;
        if (detailsScreenController.singleEventLoading.value.isLoading) {
          return Center(child: SpinKitCircle(color: AppColors.primary));
        }
        if (event == null) {
          return const Center(child: Text("Event not found"));
        }
        return SingleChildScrollView(
          padding: EdgeInsets.symmetric(vertical: 26.0.h, horizontal: 20.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Image.asset(
                    EventImageHelper.getEventImage(event.me?.rsvpStatus ?? ""),
                    height: 24.h,
                    width: 24.w,
                  ),
                  SizedBox(width: 8.w),
                  PrimaryText(
                    text: event.me?.rsvpStatus ?? "",
                    fontSize: 14.sp,
                    color: AppColors.textSecondary,
                  ),
                  Spacer(),
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 12.w,
                      vertical: 6.h,
                    ),
                    decoration: BoxDecoration(
                      color: event.status == "Pending"
                          ? Colors.orange
                          : event.status == "Accepted"
                          ? Colors.green
                          : event.status == "Canceled"
                          ? Colors.red
                          : AppColors.primary,
                      borderRadius: BorderRadius.circular(100.r),
                    ),
                    child: Text(
                      event.me?.rsvpStatus ?? "",
                      style: TextStyle(
                        color: event.status == "Pending"
                            ? Colors.white
                            : event.status == "Accepted"
                            ? Colors.white
                            : event.status == "Canceled"
                            ? Colors.white
                            : Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 12.sp,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 12.h),
              PrimaryText(
                text: event.title ?? "Unknown",
                fontSize: 20.sp,
                fontWeight: FontWeight.w500,
              ),
              SizedBox(height: 8.h),
              PrimaryText(
                text: event.description ?? "Unknown",
                fontSize: 14.sp,
                fontWeight: FontWeight.w400,
                color: AppColors.textSecondary,
              ),
              SizedBox(height: 16.h),
              Row(
                children: [
                  Image(
                    image: AssetImage(IconPath.calenderIcon),
                    height: 18.h,
                    width: 18.h,
                  ),
                  SizedBox(width: 6.w),
                  Text(
                    "${TimeHelper.formatDateToReadable(event.startDate.toString())}  •  ${TimeHelper.formatTimeTo12Hour(event.startTime.toString())}",
                    style: TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 14.sp,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 8.h),
              // Location
              Row(
                children: [
                  Image(
                    image: AssetImage(IconPath.locationsIcon),
                    height: 18.h,
                    width: 18.h,
                  ),
                  SizedBox(width: 6.w),
                  Text(
                    event.placeName ?? "Unknown",
                    style: TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 14.sp,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 8.h),
              PrimaryText(
                text: "Location",
                fontSize: 16.sp,
                fontWeight: FontWeight.w400,
                color: AppColors.textSecondary,
              ),
              SizedBox(height: 8.h),
              Container(
                height: 147.h,
                width: MediaQuery.of(context).size.width,
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage(ImagePath.mapImage),
                    fit: BoxFit.cover,
                  ),
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              SizedBox(height: 20.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  PrimaryText(
                    text: "Participants",
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w500,
                  ),
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(100.r),
                      border: Border.all(color: AppColors.primary),
                    ),
                    child: Center(
                      child: Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: 10.0.w,
                          vertical: 2.h,
                        ),
                        child: PrimaryText(
                          text: "30 Invited",
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w400,
                          color: AppColors.primary,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 24),
              ListView.separated(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                padding: EdgeInsets.all(12),
                itemCount: event.hostsParticipants?.length ?? 0,
                separatorBuilder: (_, __) => SizedBox(height: 10.h),
                itemBuilder: (context, index) {
                  final p = event.hostsParticipants?[index];
                  return ParticipantListCard(
                    name: p?.user?.fullName ?? "Unknown",
                    imagePath: p?.user?.avatar ?? "Unknown",
                    role: p?.role ?? "Unknown",
                  );
                },
              ),
              SizedBox(height: 24),
              PrimaryText(
                text: "Going (${event.acceptedParticipants?.length ?? 0})",
                fontSize: 16.sp,
                fontWeight: FontWeight.w500,
                color: AppColors.primary,
              ),
              SizedBox(height: 20.h),
              ListView.builder(
                shrinkWrap: true, 
                physics:
                    NeverScrollableScrollPhysics(), 
                itemCount: event.acceptedParticipants?.length ?? 0,
                itemBuilder: (context, index) {
                  final p = event.acceptedParticipants?[index];
                  return Padding(
                    padding: EdgeInsets.symmetric(vertical: 6.h),
                    child: Row(
                      children: [
                        CircleAvatar(
                          radius: 20,
                          backgroundImage: NetworkImage(p?.user?.avatar),
                        ),
                        SizedBox(width: 8.w),
                        PrimaryText(
                          text: p?.user?.fullName ?? "Unknown",
                          fontSize: 18.sp,
                          fontWeight: FontWeight.w400,
                          color: AppColors.textSecondary,
                        ),
                      ],
                    ),
                  );
                },
              ),
              SizedBox(height: 20.h),
              PrimaryText(
                text: "Declined (${event.cancelledParticipants?.length ?? 0})",
                fontSize: 16.sp,
                fontWeight: FontWeight.w500,
                color: AppColors.primary,
              ),
              SizedBox(height: 20.h),
              ListView.builder(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemCount: event.cancelledParticipants?.length ?? 0,
                itemBuilder: (context, index) {
                  final p = event.cancelledParticipants?[index];
                  return Padding(
                    padding: EdgeInsets.symmetric(vertical: 6.h),
                    child: Row(
                      children: [
                        CircleAvatar(
                          radius: 20,
                          backgroundImage: NetworkImage(p?.user?.avatar),
                        ),
                        SizedBox(width: 8.w),
                        PrimaryText(
                          text: p?.user?.fullName ?? "Unknown",
                          fontSize: 18.sp,
                          fontWeight: FontWeight.w400,
                          color: AppColors.textSecondary,
                        ),
                      ],
                    ),
                  );
                },
              ),
              SizedBox(height: 32.h),
              Container(
                width: MediaQuery.of(context).size.width,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8.r),
                  color: AppColors.cardBackground,
                  border: Border.all(color: Color(0xFFD1D6DB)),
                ),
                child: Padding(
                  padding: EdgeInsets.all(10.0.r),
                  child: Column(
                    children: [
                      Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: 20.0.w,
                          vertical: 8.0.h,
                        ),
                        child: Container(
                          height: 25.h,
                          width: MediaQuery.of(context).size.width,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(4),
                            color: Color(0xFFD9D9D9),
                          ),
                        ),
                      ),
                      Container(
                        height: 25.h,
                        width: MediaQuery.of(context).size.width,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(4),
                          color: Color(0xFFD9D9D9),
                        ),
                      ),
                      SizedBox(height: 17.h),
                      PrimaryText(
                        text: "Advertisement",
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w400,
                        color: AppColors.secondary,
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 52.h),
              Row(
                children: [
                  Expanded(
                    child: CustomContainerButton(
                      width: MediaQuery.of(context).size.width,
                      text: "Accept",
                    ),
                  ),
                  SizedBox(width: 12),
                  Expanded(
                    child: CustomContainerButton(
                      width: MediaQuery.of(context).size.width,
                      backgroundColor: Colors.white,
                      borderColor: Colors.red,
                      textColor: Colors.red,
                      text: "Decline",
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      }),
    );
  }
}
