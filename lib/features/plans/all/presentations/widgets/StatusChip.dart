import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/common/widgets/primary_text.dart';
import '../../../../../core/utils/constants/app_colors.dart';

class StatusChip extends StatelessWidget {
  final String status;

  const StatusChip({super.key, required this.status});

  @override
  Widget build(BuildContext context) {
    Color bgColor;
    String text;

    switch (status) {
      case "accepted":
        bgColor = const Color(0xFF52C41A);
        text = "Accepted";
        break;
      case "cancelled":
        bgColor = const Color(0xFFFF4D4F);
        text = "Cancelled";
        break;
      case "past":
        bgColor = AppColors.primary;
        text = "Past";
        break;
      case "pending":
        bgColor = const Color(0xFFFAAD14);
        text = "Pending";
      case "active":
        bgColor = const Color(0xFF52C41A);
        text = "Active";
      default:
        bgColor = const Color(0xFFFAAD14);
        text = "Pending";
    }

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(50), // border radius customize
      ),
      child: PrimaryText(
        text: text,
        color: Colors.white,
        fontSize: 12.sp,
        fontWeight: FontWeight.w500,
      ),
    );
  }
}
