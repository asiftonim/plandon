import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../../core/utils/constants/app_colors.dart';
import '../../../../core/utils/constants/icon_path.dart';
import '../../../../core/utils/constants/image_path.dart';
import '../../../../routes/app_routes.dart';
import '../../../plans/presentations/widgets/custom_search_feailds.dart';
import '../../../profile/controllers/profile_controller.dart';
import '../../contract_list/presentations/screens/contacts_list_screens.dart';
import '../../controllers/contact_tab_bar_controller.dart';
import '../../incoming_requst/presentations/screens/incomming_requst_screen.dart';

class ContactScreens extends StatelessWidget {
  ContactScreens({super.key});
  final TextEditingController searchController = TextEditingController();
  final LayerLink _filterLayerLink = LayerLink();
  final ContactTabBarController tabController =
      Get.find<ContactTabBarController>();
  OverlayEntry? _filterOverlay;
  final ProfileController profileController = Get.find<ProfileController>();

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
                      // Get.to(() => NotificationsScreen());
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
              CustomSearchTextField(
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
              SizedBox(height: 10.h),
              Obx(
                () => SingleChildScrollView(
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
                              color: tabController.selectedIndex.value == index
                                  ? Colors.transparent
                                  : Colors.grey,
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
                      return Center(child: ContactsListScreens());
                    case 1:
                      return Center(child: IncommingRequstScreen());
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
