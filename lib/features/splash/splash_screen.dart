import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../core/common/widgets/primary_text.dart';
import '../../core/utils/constants/app_colors.dart';
import '../../core/utils/constants/logo_path.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image(
              image: AssetImage(LogoPath.appLogo),
              height: 82.76.h,
              width: 97.83.w,
            ),
            SizedBox(height: 20.h),
            PrimaryText(
              text: "Plandoon",
              color: AppColors.primary,
              fontSize: 30.sp,
              fontWeight: FontWeight.w600,
            ),
          ],
        ),
      ),
    );
  }
}
