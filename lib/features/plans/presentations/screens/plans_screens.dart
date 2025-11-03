import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../../core/utils/constants/app_colors.dart';
import '../../../../core/utils/constants/icon_path.dart';
import '../../../../core/utils/constants/image_path.dart';
import '../../../../routes/app_routes.dart';
import '../../../profile/controllers/profile_controller.dart';
import '../../all/controllers/all_event_controllers.dart';
import '../../controllers/filter_dropdown_controller.dart';
import '../../controllers/plants_tavbar_controller.dart';
import '../../all/presentations/screens/all_plans_screens.dart';
import '../widgets/custom_search_feailds.dart';
import '../widgets/filter_action_menu.dart';

class PlansScreens extends StatelessWidget {
  PlansScreens({super.key});
  final TextEditingController searchController = TextEditingController();
  final FilterController filterController = Get.put(FilterController());
  final LayerLink _filterLayerLink = LayerLink();
  final PlantsTabBarController tabController =
      Get.find<PlantsTabBarController>();
  OverlayEntry? _filterOverlay;
  final ProfileController profileController = Get.find<ProfileController>();
  final AllEventController allEventController = Get.find<AllEventController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.0.w),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Obx(
                    () => CircleAvatar(
                      radius: 20.r,
                      backgroundImage:
                          profileController.selectedImage.value == null
                          ? (profileController
                                        .profileModel
                                        .value
                                        .data
                                        ?.avatar !=
                                    null)
                                ? NetworkImage(
                                    profileController
                                            .profileModel
                                            .value
                                            .data
                                            ?.avatar ??
                                        'https://randomuser.me/api/portraits/men/34.jpg',
                                  )
                                : NetworkImage(
                                    'https://randomuser.me/api/portraits/men/34.jpg',
                                  )
                          : FileImage(profileController.selectedImage.value!),
                    ),
                  ),
                  Image(
                    image: AssetImage(ImagePath.appbarImage),
                    height: 22.h,
                    width: 139.w,
                  ),
                  GestureDetector(
                    onTap: () {
                      AppRouter.route.pushNamed(RoutePath.notificationsScreen);
                    },
                    child: Image(
                      image: AssetImage(IconPath.notifications),
                      height: 24.h,
                      width: 24.w,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 24.h),
              Row(
                children: [
                  Expanded(
                    child: CustomSearchTextField(
                      controller: searchController,
                      hintText: "Search Event Name...",
                      prefixIcon: Image(
                        image: AssetImage(IconPath.search),
                        height: 20.h,
                        width: 20.w,
                      ),
                      keyboardType: TextInputType.emailAddress,
                      onChanged: (value) {
                        print("Text changed: $value");
                      },
                    ),
                  ),
                  SizedBox(width: 12.w),
                  GestureDetector(
                    onTap: () {
                      FilterActionMenu.show(context);
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(50),
                        border: Border.all(
                          color: Colors.grey.withValues(alpha: 0.4),
                          width: 1.5.w,
                        ),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(9.0),
                        child: Image(
                          image: AssetImage(IconPath.filterIcon),
                          height: 23.h,
                          width: 23.w,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 14.h),
              Obx(
                () => SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: List.generate(
                      tabController.tabs.length,
                      (index) => GestureDetector(
                        onTap: () => tabController.changeTab(index),
                        child: Container(
                          margin: EdgeInsets.only(right: 8.w),
                          padding: EdgeInsets.symmetric(
                            horizontal: 10.w,
                            vertical: 8.h,
                          ),
                          decoration: BoxDecoration(
                            color: tabController.selectedIndex.value == index
                                ? AppColors.primary
                                : Colors.transparent,
                            borderRadius: BorderRadius.circular(50),
                            border: Border.all(
                              width: 1.5.w,
                              color: tabController.selectedIndex.value == index
                                  ? Colors.transparent
                                  : Colors.grey.withValues(alpha: 0.4)
                            ),
                          ),
                          child: Text(
                            tabController.tabs[index],
                            style: TextStyle(
                              color: tabController.selectedIndex.value == index
                                  ? Colors.white
                                  : Colors.black,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 12.h),

              // Tab Views
              Expanded(
                child: Obx(() {
                  switch (tabController.selectedIndex.value) {
                    case 0:
                      allEventController.getPlan();
                      return Center(child: EventScreen());
                    case 1:
                      allEventController.getPlan(eventsCreatedByMe: true);
                      return Center(child: EventScreen());
                    case 2:
                      allEventController.getPlan(eventsInvitedTo: true);
                      return Center(child: EventScreen());
                    case 3:
                      allEventController.getPlan(eventsAccepted: true);
                      return Center(child: EventScreen());
                    case 4:
                      allEventController.getPlan(eventsDeclined: true);

                      return Center(child: EventScreen());
                    case 5:
                      allEventController.getPlan(pastEvent: true);
                      return Center(child: EventScreen());
                    default:
                      return const SizedBox();
                  }
                }),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
