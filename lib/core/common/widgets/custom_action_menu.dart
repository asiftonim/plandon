import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fullp/core/common/widgets/primary_text.dart';
import '../../../routes/app_routes.dart';

class CustomActionMenu {
  static void show(BuildContext context) {
    final RenderBox button = context.findRenderObject() as RenderBox;
    final RenderBox overlay =
        Overlay.of(context).context.findRenderObject() as RenderBox;

    final RelativeRect position = RelativeRect.fromRect(
      Rect.fromPoints(
        button.localToGlobal(
          Offset(button.size.width - 20, 60),
          ancestor: overlay,
        ),
        button.localToGlobal(
          button.size.bottomRight(Offset(-20, 80)),
          ancestor: overlay,
        ),
      ),
      Offset.zero & overlay.size,
    );
    showMenu(
      context: context,
      position: position,
      color: Colors.white,
      items: [
        PopupMenuItem(
          onTap: () {
            // Get.to(() => ReportScreens());
            AppRouter.route.pushNamed(RoutePath.reportScreens);
          },
          child: Center(
            child: PrimaryText(
              text: 'Report this event',
              fontSize: 12.sp,
              fontWeight: FontWeight.w400,
            ),
          ),
        ),
      ],
    );
  }
}
