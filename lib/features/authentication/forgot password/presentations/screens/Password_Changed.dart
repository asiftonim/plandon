import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/common/widgets/primary_text.dart';
import '../../../../../core/utils/constants/image_path.dart';

class PasswordChanged extends StatelessWidget {
  const PasswordChanged({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Image(
              image: AssetImage(ImagePath.passwordChanged),
              width: 175.42.w,
              height: 157.99.h,
            ),
            SizedBox(height: 36.h),
            PrimaryText(
              text: "Password Changed",
              fontSize: 20.sp,
              fontWeight: FontWeight.w600,
            ),
            PrimaryText(
              text:
                  "Password changed successfully, you can\n        login again with new password",
              fontSize: 14.sp,
              fontWeight: FontWeight.w400,
            ),
          ],
        ),
      ),
    );
  }
}
