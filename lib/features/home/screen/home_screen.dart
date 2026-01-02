import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tests_app_4/app/widgets/custom_button/custom_button.dart';
import 'package:tests_app_4/core/constant/app_colors.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<String> text = ['Thyroid', 'Adrenal', "Pancreas", "Pituitary"];
  List<String> text1 = ['Melting', 'Boiling', "Freezing", "Condensation"];
  int selectedButton = 0;
  int selectedButton1 = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Icon(Icons.arrow_back_ios_rounded, color: Color(0xff000000)),
      ),
      body: SingleChildScrollView(
        scrollDirection: Axis.vertical,
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: Column(
            children: [
              Padding(
                padding: EdgeInsets.symmetric(vertical: 12.w),
                child: Container(
                  alignment: Alignment.center,
                  height: 102.h,
                  width: double.maxFinite,
                  decoration: BoxDecoration(
                    border: const Border(
                      bottom: BorderSide(color: Color(0xffA5A5AB), width: 0.4),
                    ),
                  ),
                  child: Column(
                    children: [
                      Text(
                        "NEET Previous Paper",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w600,
                          color: AppColors.primary,
                        ),
                      ),
                      SizedBox(height: 6.h),
                      Text(
                        textAlign: TextAlign.center,
                        "This is a view-only paper. The correct answer is highlighted for each question.",
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.w),
                height: 396.h,
                width: double.maxFinite,
                decoration: BoxDecoration(
                  color: Color(0xffD0E2FC),
                  borderRadius: BorderRadius.circular(12.r),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Question 1",
                      style: TextStyle(
                        color: AppColors.textSecondary,
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    Text(
                      "Subject: Biology | Chapter: Human Physiology",
                      style: TextStyle(
                        color: AppColors.textSecondary,
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    SizedBox(height: 16.h),
                    Text(
                      "Which of the following glands is both an endocrine and an exocrine gland?",
                      style: TextStyle(
                        color: AppColors.textSecondary,
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    SizedBox(height: 20.h),
                    ListView.builder(
                      itemCount: text.length,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemBuilder: (context, index) {
                        final bool SelectedButton = selectedButton == index;
                        return GestureDetector(
                          onTap: () {
                            setState(() {
                              selectedButton = index;
                            });
                          },
                          child: Padding(
                            padding: EdgeInsets.symmetric(vertical: 4.w),
                            child: Container(
                              padding: EdgeInsets.symmetric(
                                horizontal: 20.w,
                                vertical: 17.w,
                              ),
                              height: 56.h,
                              width: double.maxFinite,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(12),
                                color: SelectedButton
                                    ? AppColors.green
                                    : Color(0xffFFFFFF),
                                border: Border.all(
                                  color: SelectedButton
                                      ? AppColors.borderGreen
                                      : Colors.transparent,
                                ),
                              ),
                              child: Text(
                                text[index],
                                style: TextStyle(
                                  color: AppColors.textSecondary,
                                  fontSize: 14.sp,
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
              SizedBox(height: 20.h),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.w),
                height: 417.h,
                width: double.maxFinite,
                decoration: BoxDecoration(
                  color: Color(0xffD0E2FC),
                  borderRadius: BorderRadius.circular(12.r),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Question 2",
                      style: TextStyle(
                        color: AppColors.textSecondary,
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    Text(
                      "Subject: Chemistry | Chapter: Organic Chemistry",
                      style: TextStyle(
                        color: AppColors.textSecondary,
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    SizedBox(height: 16.h),
                    Text(
                      "The process of converting a liquid to a gas at a fixed temperature is called what?",
                      style: TextStyle(
                        color: AppColors.textSecondary,
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    SizedBox(height: 20.h),
                    ListView.builder(
                      itemCount: text.length,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemBuilder: (context, index) {
                        final bool SelectedButton1 = selectedButton1 == index;
                        return GestureDetector(
                          onTap: () {
                            setState(() {
                              selectedButton1 = index;
                            });
                          },
                          child: Padding(
                            padding: EdgeInsets.symmetric(vertical: 4.w),
                            child: Container(
                              padding: EdgeInsets.symmetric(
                                horizontal: 20.w,
                                vertical: 17.w,
                              ),
                              height: 56.h,
                              width: double.maxFinite,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(12),
                                color: SelectedButton1
                                    ? AppColors.green
                                    : Color(0xffFFFFFF),
                                border: Border.all(
                                  color: SelectedButton1
                                      ? AppColors.borderGreen
                                      : Colors.transparent,
                                ),
                              ),
                              child: Text(
                                text1[index],
                                style: TextStyle(
                                  color: AppColors.textSecondary,
                                  fontSize: 14.sp,
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
              Padding(
                padding: EdgeInsets.symmetric(vertical: 32.w),
                child: CustomButton(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
