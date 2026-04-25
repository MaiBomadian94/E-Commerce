import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../utils/theming/app_colors.dart';
import '../../utils/theming/app_text_style.dart';

class CustomElevatedButton extends StatelessWidget {
  const CustomElevatedButton({
    super.key,
    this.onPressed,
    required this.buttonTitle,
  });

  final void Function()? onPressed;
  final String buttonTitle;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.primaryColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(25.r),
        ),

        minimumSize: Size(double.infinity, 48.h),
      ),
      child: Text(buttonTitle, style: AppTextStyle.textTitle14medium.copyWith(color: AppColors.white)),
    );
  }
}
