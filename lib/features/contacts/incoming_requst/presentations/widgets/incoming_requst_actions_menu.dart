import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../../../core/common/widgets/custom_dialog_box.dart';
import '../../../../../core/common/widgets/primary_text.dart';
import '../../../../../core/utils/constants/icon_path.dart';
import '../../controllers/incoming_requst_controller.dart';

class IncomingRequstActionMenu {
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
            final incoming_requst_Contacts_Controller controller = Get.put(
              incoming_requst_Contacts_Controller(),
            );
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
                    // controller.blockRequest(userId);
                  },
                  description: '',
                ),
              );
            });
          },
          value: 'block',
          child: SizedBox(
            height: 31.h,
            width: 32.w,
            child: PrimaryText(
              text: 'Block',
              fontSize: 12.sp,
              fontWeight: FontWeight.w400,
            ),
          ),
        ),
      ],
    );
  }
}
