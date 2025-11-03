import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';


import '../../../core/common/widgets/custom_text_field.dart';
import '../../../core/common/widgets/primary_text.dart';
import '../../../core/utils/constants/app_colors.dart';
import '../../plans/presentations/widgets/custom_container_button.dart';
import '../controllers/report_chackbox_controller.dart';
class ReportScreens extends StatelessWidget {
   ReportScreens({super.key});
  final TextEditingController emailController = TextEditingController();
   final TextEditingController discrivereportController = TextEditingController();
   final ReportCheckboxController controller = Get.put(ReportCheckboxController());
   List<String> labels = ["Host tried to expose who selected Not Going.",
     "Harassment or abusive behaviour.",
     "Spam or fake plan.",
     "Wrong or unsafe venue details.",
     "Other",

   ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        centerTitle: true,
        title: PrimaryText(
          text: "Report Event",
          fontSize: 20.sp,
          fontWeight: FontWeight.w500,
        ),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.0.w,vertical: 30.0.h),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              PrimaryText(text: "Who misused?",
                fontSize: 16.sp,
                fontWeight: FontWeight.w400,
              ),
              SizedBox(height: 12.sp,),
              CustomTextField(
                hintText:"Select a user",
                controller:emailController,
                fillColor: AppColors.cardBackground,
                suffixIcon: Icon(Icons.keyboard_arrow_down_outlined,size: 25.sp,),
              ),SizedBox(height: 24.h,),
              PrimaryText(text: "What happened? (Select all that apply)",
                fontSize: 16.sp,
                fontWeight: FontWeight.w400,
              ),
          
              Column(
                children: List.generate(labels.length, (index) {
                  return Obx(() => Row(
                    children: [
                      Checkbox(
                        activeColor: AppColors.primary,
                        checkColor: Colors.white,
                        side: const BorderSide(
                          color: Colors.grey,
                          width: 1,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(3),
                        ),
                        value: controller.checkList[index].value,
                        onChanged: (val) {
                          controller.checkList[index].value = val ?? false;
                        },
                      ),
                      PrimaryText(text: labels[index],color: AppColors.secondary,),
                    ],
                  ));
                }),
              ),
              PrimaryText(text: "Please provide details",
                fontSize: 16.sp,
                fontWeight: FontWeight.w400,
              ),
              SizedBox(height: 12.h,),
              CustomTextField(
                hintText: "Describe what happened...",
                  controller: discrivereportController,
                fillColor:AppColors.cardBackground,
                maxLines: 4,
              ),
              SizedBox(height: 150.h,),
              CustomContainerButton(
                  width: MediaQuery.of(context).size.width,
                  backgroundColor: Colors.red,
                  textColor:Colors.white,
                  text: "Submit Report"
              ),
            ],
          ),
        ),
      ),
    );
  }
}
