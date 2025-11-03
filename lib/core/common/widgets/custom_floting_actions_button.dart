import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../routes/app_routes.dart';
import '../../utils/constants/app_colors.dart';

class CustomFlotingActionButton extends StatelessWidget {
  final Widget? navigateTo;
  final IconData icon;
  final Color backgroundColor;
  final Color iconColor;
  final double iconSize;

  const CustomFlotingActionButton({
    super.key,
    this.navigateTo,
    this.icon = Icons.add,
    this.backgroundColor = AppColors.primary,
    this.iconColor = Colors.white,
    this.iconSize = 24,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        if (navigateTo != null) {
          Get.to(() => navigateTo!);
        } else {
          AppRouter.route.pushNamed(RoutePath.createPlansScreens);
        }
      },
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(100),
          color: backgroundColor,
          border: Border.all(color: Colors.white),
        ),
        child: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Icon(icon, color: iconColor, size: iconSize.sp),
        ),
      ),
    );
  }
}
