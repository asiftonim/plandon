import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/common/widgets/primary_text.dart';
import '../../../../core/utils/constants/app_colors.dart';
class TermsAndConditionsScreen extends StatelessWidget {
  const TermsAndConditionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8.r),
                  color:AppColors.cardBackground,
                  border: Border.all(
                    color:AppColors.textGrey.withValues(alpha: 0.3),
                    width: 1.8
                  )
                ),child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    children: [
                      Container(
                        width: double.infinity,
                        height: 25.h,
                        decoration: BoxDecoration(
                          color: AppColors.textGrey.withValues(alpha: 0.2),
                          borderRadius: BorderRadius.circular(4.r),
                        ),
                      ),SizedBox(height: 10.h,),
                      Container(
                        margin: EdgeInsets.symmetric(horizontal: 30.w),
                        width: double.infinity,
                        height: 25.h,
                        decoration: BoxDecoration(
                          color: AppColors.textGrey.withValues(alpha: 0.2),
                          borderRadius: BorderRadius.circular(4.r),
                        ),
                      ),SizedBox(height: 17.h,),
                      PrimaryText(text: "Advertisement",
                        color: AppColors.textGrey,
                      )
                    ],
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
