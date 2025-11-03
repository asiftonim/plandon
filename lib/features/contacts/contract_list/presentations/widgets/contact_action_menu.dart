import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../../../core/common/widgets/custom_dialog_box.dart';
import '../../../../../core/common/widgets/primary_text.dart';
import '../../../../../core/utils/constants/icon_path.dart';
import '../../../../../routes/app_routes.dart';
import '../../controllers/all_my_contact_controller.dart';

class ContactActionMenu {
  static Future<void> show(
    BuildContext context,
    Offset offset,
    Size size,
    String userName,
    String userId,
  ) async {
    final RenderBox overlay =
        Overlay.of(context).context.findRenderObject() as RenderBox;

    final RelativeRect position = RelativeRect.fromRect(
      Rect.fromPoints(offset, offset + Offset(size.width, size.height)),
      Offset.zero & overlay.size,
    );

    await showMenu(
      context: context,
      position: position,
      color: Colors.white,
      items: [
        PopupMenuItem(
          onTap: () {
            final AllMyContactController allMyContactController =
                Get.find<AllMyContactController>();
            Future.delayed(Duration.zero, () {
              showDialog(
                context: context,
                builder: (context) => CustomDialogBox(
                  leftButtonText: "Yes",
                  rightButtonText: "No",
                  title: "You are blocking $userName. Are you sure?",
                  image: Image.asset(
                    IconPath.reportIcon,
                    height: 24.h,
                    width: 24.w,
                  ),
                  onPressed: () {
                    allMyContactController.blockContact(userId).then((value) {
                      AppRouter.route.pop();
                    });
                  },
                  description: '',
                ),
              );
            });
          },
          value: 'block',
          child: PrimaryText(
            text: 'Block',
            fontSize: 12.sp,
            fontWeight: FontWeight.w400,
          ),
        ),
        PopupMenuItem(
          onTap: () {
            Future.delayed(Duration.zero, () {
              showDialog(
                context: context,
                builder: (context) => CustomDialogBox(
                  leftButtonText: "Yes",
                  rightButtonText: "No",
                  title:
                      "You are removing $userName from your contact list. Are you sure?",
                  image: Image.asset(
                    IconPath.reportIcon,
                    height: 24.h,
                    width: 24.w,
                  ),
                  onPressed: () {
                    final AllMyContactController allMyContactController =
                        Get.find<AllMyContactController>();
                    allMyContactController.removeContact(userId).then((value) {
                      AppRouter.route.pop();
                    });
                  },
                  description: '',
                ),
              );
            });
          },
          value: 'remove',
          child: PrimaryText(
            text: 'Remove connection',
            fontSize: 12.sp,
            fontWeight: FontWeight.w400,
          ),
        ),
      ],
    );
  }
}
