import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/common/widgets/primary_text.dart';
import '../../../../../core/utils/constants/app_colors.dart';

class ParticipantListCard extends StatelessWidget {
  final String name;
  final String imagePath;
  final String role;

  const ParticipantListCard({
    super.key,
    required this.name,
    required this.imagePath,
    required this.role,
  });

  Color _getRoleColor() {
    switch (role) {
      case "Host":
        return AppColors.primary;
      case "Speaker":
        return Colors.green;
      case "Listener":
        return Colors.grey;
      default:
        return Colors.blueGrey;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.of(context).size.width,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8.r),
        color: const Color(0xFFF3F3F3),
      ),
      child: Padding(
        padding: const EdgeInsets.all(1.0),
        child: Row(
          children: [
            CircleAvatar(
              radius: 20,
              backgroundImage: imagePath.startsWith("http")
                  ? NetworkImage(imagePath)
                  : AssetImage(imagePath) as ImageProvider,
            ),
            SizedBox(width: 8.w),
            PrimaryText(
              text: name,
              fontSize: 18.sp,
              fontWeight: FontWeight.w400,
              color: AppColors.textSecondary,
            ),
            const Spacer(),
            Container(
              decoration: BoxDecoration(
                color: _getRoleColor(),
                borderRadius: BorderRadius.circular(100.r),
              ),
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 10.0.w, vertical: 2.h),
                child: PrimaryText(
                  text: role,
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w400,
                  color: Colors.white,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
