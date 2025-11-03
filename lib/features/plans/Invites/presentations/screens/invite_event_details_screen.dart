import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/common/widgets/custom_action_menu.dart';
import '../../../../../core/common/widgets/primary_text.dart';
import '../../../../../core/utils/constants/app_colors.dart';
import '../../../../../core/utils/constants/icon_path.dart';
import '../../../../../core/utils/constants/image_path.dart';
import '../../../all/models/event_model.dart';
import '../../../all/presentations/widgets/event_image_helper.dart';
import '../../../all/presentations/widgets/participant_list_card.dart';
import '../../../presentations/widgets/custom_container_button.dart';


class InviteEventDetailsScreen extends StatelessWidget {
  final EventModel event;

  InviteEventDetailsScreen({super.key, required this.event});
  final List<Map<String, String>> participants = [
    {
      "name": "Mike Chen",
      "image": "https://i.pravatar.cc/150?img=3",
      "role": "Host",
    },
    {
      "name": "Asif Tonim",
      "image": "https://i.pravatar.cc/150?img=5",
      "role": "Host",
    },
  ];
  final List<Map<String, String>> GoingList = [
    {
      "name": "Mike Chen",
      "image": "https://i.pravatar.cc/150?img=3",
    },
    {
      "name": "Asif Tonim",
      "image": "https://i.pravatar.cc/150?img=5",
    },
    {
      "name": "Rana",
      "image": "https://i.pravatar.cc/150?img=6",
    },
  ];
  final List<Map<String, String>> DeclinedList = [
    {
      "name": "Mike Chen",
      "image": "https://i.pravatar.cc/150?img=3",
      "role": "Host",
    },
    {
      "name": "Asif Tonim",
      "image": "https://i.pravatar.cc/150?img=5",
      "role": "Host",
    },
  ];


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        actions: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: GestureDetector(
              onTap: (){
                CustomActionMenu.show(context);
              },
                child: Icon(Icons.more_vert)),
          )
        ],
        centerTitle: true,
        title: PrimaryText(text:"Plan Details",fontSize: 20.sp,fontWeight: FontWeight.w500,),
        backgroundColor:Colors.white,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(vertical: 26.0.h,horizontal: 20.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Image.asset(
                  EventImageHelper.getEventImage(event.eventType),
                  height: 24.h,
                  width: 24.w,
                ),SizedBox(width: 8.w,),
                PrimaryText(text:event.eventType,fontSize: 14.sp,color: AppColors.textSecondary,),
                Spacer(),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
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
                    event.status,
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
                )

              ],
            ),
            SizedBox(height: 12.h),
            PrimaryText(text: "Weekend Hangout",fontSize: 20.sp,fontWeight: FontWeight.w500,),
            SizedBox(height: 8.h),
            PrimaryText(text: "The Plan Details page shows event info with cover image, time, location, participants, action buttons, and a banner ad at the bottom.",
              fontSize: 14.sp,
              fontWeight: FontWeight.w400,
              color: AppColors.textSecondary,
            ),SizedBox(height: 16.h,),
            Row(
              children: [
                Image(
                  image: AssetImage(IconPath.calenderIcon),
                  height: 18.h,
                  width: 18.h,
                ),
                SizedBox(width: 6.w),
                Text(event.date, style: TextStyle(color: AppColors.textSecondary)),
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
                Text(event.location, style: TextStyle(color: AppColors.textSecondary)),
              ],
            ),
            SizedBox(height: 8.h),
            PrimaryText(text: "Location",fontSize: 16.sp,fontWeight: FontWeight.w400,color: AppColors.textSecondary,),
            SizedBox(height: 8.h),
            Container(
              height: 147.h,
              width: MediaQuery.of(context).size.width,
              decoration: BoxDecoration(
                  image: DecorationImage(image:AssetImage(ImagePath.mapImage),
                    fit: BoxFit.cover,
                  ),
                  borderRadius: BorderRadius.circular(8)
              ),
            ),SizedBox(height: 20.h,),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                PrimaryText(text: "Participants",fontSize: 18.sp,fontWeight: FontWeight.w500,),
                Container(
                  decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(100.r),
                      border: Border.all(
                          color: AppColors.primary
                      )
                  ),child: Center(
                  child: Padding(
                    padding:EdgeInsets.symmetric(horizontal: 10.0.w,vertical: 2.h),
                    child: PrimaryText(text: "30 Invited",
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w400,
                      color: AppColors.primary,
                    ),
                  ),
                ),
                )
              ],
            ),SizedBox(height: 24,),
            ListView.separated(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              padding: EdgeInsets.all(12),
              itemCount: participants.length,
              separatorBuilder: (_, __) => SizedBox(height: 10.h),
              itemBuilder: (context, index) {
                final p = participants[index];
                return ParticipantListCard(
                  name: p["name"]!,
                  imagePath: p["image"]!,
                  role: p["role"]!,
                );
              },
            ),SizedBox(height: 24,),
            PrimaryText(text: "Going (10)",
              fontSize: 16.sp,
              fontWeight: FontWeight.w500,
              color: AppColors.primary,
            ),
            SizedBox(height: 20.h,),
            ListView.builder(
              shrinkWrap: true, // Column এর ভেতরে রাখলে দরকার
              physics: NeverScrollableScrollPhysics(), // parent scroll ব্যবহার হবে
              itemCount: GoingList.length,
              itemBuilder: (context, index) {
                final p = GoingList[index];
                return Padding(
                  padding: EdgeInsets.symmetric(vertical: 6.h),
                  child: Row(
                    children: [
                      CircleAvatar(
                        radius: 20,
                        backgroundImage: p["image"]!.startsWith("http")
                            ? NetworkImage(p["image"]!)
                            : AssetImage(p["image"]!) as ImageProvider,
                      ),
                      SizedBox(width: 8.w),
                      PrimaryText(
                        text: p["name"]!,
                        fontSize: 18.sp,
                        fontWeight: FontWeight.w400,
                        color: AppColors.textSecondary,
                      ),
                    ],
                  ),
                );
              },
            ),SizedBox(height: 20.h,),
            PrimaryText(text: "Declined (10)",
              fontSize: 16.sp,
              fontWeight: FontWeight.w500,
              color: AppColors.primary,
            ),SizedBox(height: 20.h,),
            ListView.builder(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              itemCount: DeclinedList.length,
              itemBuilder: (context, index) {
                final p = DeclinedList[index];
                return Padding(
                  padding: EdgeInsets.symmetric(vertical: 6.h),
                  child: Row(
                    children: [
                      CircleAvatar(
                        radius: 20,
                        backgroundImage: p["image"]!.startsWith("http")
                            ? NetworkImage(p["image"]!)
                            : AssetImage(p["image"]!) as ImageProvider,
                      ),
                      SizedBox(width: 8.w),
                      PrimaryText(
                        text: p["name"]!,
                        fontSize: 18.sp,
                        fontWeight: FontWeight.w400,
                        color: AppColors.textSecondary,
                      ),
                    ],
                  ),
                );
              },
            ),SizedBox(height: 32.h),
            Container(
              width: MediaQuery.of(context).size.width,
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8.r),
                  color: AppColors.cardBackground,
                  border: Border.all(
                    color: Color(0xFFD1D6DB),
                  )
              ),
              child: Padding(
                padding: EdgeInsets.all(10.0.r),
                child: Column(
                  children: [
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 20.0.w,vertical: 8.0.h),
                      child: Container(
                        height: 25.h,
                        width: MediaQuery.of(context).size.width,
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(4),
                            color: Color(0xFFD9D9D9)
                        ),
                      ),
                    ),
                    Container(
                      height: 25.h,
                      width: MediaQuery.of(context).size.width,
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(4),
                          color: Color(0xFFD9D9D9)
                      ),
                    ),SizedBox(height: 17.h,),
                    PrimaryText(text: "Advertisement",
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w400,
                      color: AppColors.secondary,
                    )
                  ],
                ),
              ),
            ),SizedBox(height: 52.h,),
            Row(
              children: [
                Expanded(
                  child: CustomContainerButton(
                      width: MediaQuery.of(context).size.width,
                      text: "Accept"
                  ),
                ),SizedBox(width: 12,),
                Expanded(
                  child: CustomContainerButton(
                      width: MediaQuery.of(context).size.width,
                      backgroundColor: Colors.white,
                      borderColor: Colors.red,
                      textColor: Colors.red,
                      text: "Decline"
                  ),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
