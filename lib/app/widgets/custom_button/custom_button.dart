import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tests_app_4/core/constant/app_colors.dart';

class CustomButton extends StatefulWidget {
  const CustomButton({super.key});

  @override
  State<CustomButton> createState() => _CustomButtonState();
}

class _CustomButtonState extends State<CustomButton> {
  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.center,
      height: 56.h,
      width: double.maxFinite,
      decoration: BoxDecoration(
        color:AppColors.buttonPrimary,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        "Continue",
        style: TextStyle(
          color: Color(0xffFFFFFF),
          fontSize:16.sp,
          fontWeight: FontWeight.w400,
        ),
      ),
    );
  }
}
