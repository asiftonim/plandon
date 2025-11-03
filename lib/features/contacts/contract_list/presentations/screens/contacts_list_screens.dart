import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:get/get.dart';
import '../../../../../core/common/widgets/custom_dialog_box.dart';
import '../../../../../core/common/widgets/primary_text.dart';
import '../../../../../core/utils/constants/app_colors.dart';
import '../../../../../core/utils/constants/icon_path.dart';
import '../../../../../routes/app_routes.dart';
import '../../../../plans/presentations/widgets/custom_container_button.dart';
import '../../controllers/all_my_contact_controller.dart';
import '../../controllers/contact_list_controller.dart';
import '../widgets/contact_action_menu.dart';

class ContactsListScreens extends StatelessWidget {
  ContactsListScreens({super.key});
  final ContactsController controller = Get.find<ContactsController>();
  final AllMyContactController allMyContactController =
      Get.find<AllMyContactController>();

  void _showUserBottomSheet(BuildContext context, user, contact) {
    showModalBottomSheet(
      backgroundColor: Colors.white,
      context: context,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
      ),
      builder: (context) {
        return Padding(
          padding: EdgeInsets.all(16.w),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox(height: 14.h),
              PrimaryText(
                text: "Profile",
                fontSize: 18.sp,
                fontWeight: FontWeight.w600,
              ),
              SizedBox(height: 32.h),

              /// Profile Pic
              CircleAvatar(
                radius: 50.r,
                backgroundImage: NetworkImage(user.avatar ?? ""),
              ),
              SizedBox(height: 16.h),

              /// Name
              PrimaryText(
                color: AppColors.secondary,
                fontSize: 20.sp,
                fontWeight: FontWeight.w500,
                text: user.fullName ?? "",
              ),
              SizedBox(height: 4.h),
              PrimaryText(text: user.email ?? "", color: AppColors.secondary),

              SizedBox(height: 32.h),

              /// Buttons
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Expanded(
                    child: CustomContainerButton(
                      width: MediaQuery.of(context).size.width,
                      text: !contact.isFavorite ? "Favorite" : "Unfavorite",
                      onTap: () {
                        allMyContactController
                            .favoriteContact(contact.id ?? '')
                            .then((value) {
                              AppRouter.route.pop();
                            });
                      },
                    ),
                  ),
                  SizedBox(width: 12),
                  Expanded(
                    child: CustomContainerButton(
                      width: MediaQuery.of(context).size.width,
                      backgroundColor: Colors.white,
                      borderColor: Colors.red,
                      textColor: Colors.red,
                      borderWidth: 1.3,
                      text: "Block",
                      onTap: () {
                        showDialog(
                          context: context,
                          builder: (context) => CustomDialogBox(
                            leftButtonText: "Yes",
                            rightButtonText: "No",
                            title:
                                "You are blocking ${user.fullName}. Are you sure?",
                            image: Image(
                              image: AssetImage(IconPath.reportIcon),
                              height: 24.h,
                              width: 24.h,
                            ),
                            onPressed: () {
                              allMyContactController
                                  .blockContact(contact.id ?? '')
                                  .then((value) {
                                    AppRouter.route.pop();
                                  });
                            },
                            description: '',
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
              SizedBox(height: 12.h),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Obx(() {
        if (allMyContactController.allMyContactLoading.value.isLoading) {
          return Center(child: SpinKitCircle(color: AppColors.primary));
        }
        final data = allMyContactController.allMyContactModel.value.data ?? [];

        if (data.isEmpty) {
          return Center(child: Text("Contact Empty"));
        }
        return ListView.separated(
          padding: EdgeInsets.zero,
          itemCount: data.length,
          separatorBuilder: (_, __) => SizedBox(height: 10.h),
          itemBuilder: (context, index) {
            final contactFull = data[index];
            final contact = data[index].receiver;
            return Padding(
              padding: EdgeInsets.symmetric(horizontal: 0.w, vertical: 3.h),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  InkWell(
                    onTap: () =>
                        _showUserBottomSheet(context, contact, contactFull),
                    child: Row(
                      children: [
                        CircleAvatar(
                          radius: 27,
                          backgroundImage: NetworkImage(contact?.avatar ?? ''),
                        ),
                        SizedBox(width: 8.w),
                        Text(
                          contact?.fullName ?? 'Unknown',
                          style: TextStyle(
                            fontSize: 18.sp,
                            fontWeight: FontWeight.w400,
                            color: Colors.black87,
                          ),
                        ),
                      ],
                    ),
                  ),
                  // Icons Row
                  Row(
                    children: [
                      GestureDetector(
                        onTap: () {
                          controller.toggleFavorite(index);
                          allMyContactController.favoriteContact(
                            contactFull.id ?? '',
                          );
                        },
                        child: Image.asset(
                          contactFull.isFavorite == true
                              ? IconPath.starIcon
                              : IconPath.starIcongray,
                          height: 32.h,
                          width: 32.w,
                        ),
                      ),
                      SizedBox(width: 8.w),
                      Builder(
                        builder: (menuContext) {
                          return GestureDetector(
                            onTap: () {
                              final RenderBox button =
                                  menuContext.findRenderObject() as RenderBox;

                              ContactActionMenu.show(
                                menuContext,
                                button.localToGlobal(Offset.zero),
                                button.size,
                                contact?.fullName ?? 'Unknown',
                                contactFull.id ?? '',
                              );
                            },
                            child: Image.asset(
                              IconPath.menuIcon,
                              height: 24.h,
                              width: 24.w,
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ],
              ),
            );
          },
        );
      }),
    );
  }
}
