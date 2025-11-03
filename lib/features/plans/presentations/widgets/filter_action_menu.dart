import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/common/widgets/primary_text.dart';


class FilterActionMenu {
  static void show(BuildContext context) {
    final RenderBox button = context.findRenderObject() as RenderBox;
    final RenderBox overlay =
    Overlay.of(context).context.findRenderObject() as RenderBox;

    final RelativeRect position = RelativeRect.fromRect(
      Rect.fromPoints(
        button.localToGlobal(
          Offset(button.size.width - 50, 120),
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

          },
          child: Center(
            child: PrimaryText(
              text: 'Newest First',
              fontSize: 12.sp,
              fontWeight: FontWeight.w400,
            ),
          ),
        ),
        PopupMenuItem(
          onTap: () {

          },
          child: Center(
            child: PrimaryText(
              text: 'Oldest First',
              fontSize: 12.sp,
              fontWeight: FontWeight.w400,
            ),
          ),
        ),
        PopupMenuItem(
          onTap: () {
          },
          child: Center(
            child: PrimaryText(
              text: 'Family',
              fontSize: 12.sp,
              fontWeight: FontWeight.w400,
            ),
          ),
        ),
        PopupMenuItem(
          onTap: () {
          },
          child: Center(
            child: PrimaryText(
              text: 'Hangout',
              fontSize: 12.sp,
              fontWeight: FontWeight.w400,
            ),
          ),
        ),
        PopupMenuItem(
          onTap: () {
          },
          child: Center(
            child: PrimaryText(
              textAlign: TextAlign.center,
              text: 'Date',
              fontSize: 12.sp,
              fontWeight: FontWeight.w400,
            ),
          ),
        ),
        PopupMenuItem(
          onTap: () {
          },
          child: Center(
            child: PrimaryText(
              text: 'Work',
              fontSize: 12.sp,
              fontWeight: FontWeight.w400,
            ),
          ),
        ),
      ],
    );
  }
}