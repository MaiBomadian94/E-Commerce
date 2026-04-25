
import 'package:e_commerce_app/core/utils/theming/app_colors.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'font_weight.dart';

class AppTextStyle {
  AppTextStyle._();

  static TextStyle headline = TextStyle(
    fontSize: 34.sp,
    fontWeight: FontWeightHelper.bold,
    fontFamily: 'Metropolis',
  );

  static TextStyle textTitle14medium = TextStyle(
    fontSize: 14.sp,
    fontWeight: FontWeightHelper.medium,
    fontFamily: 'Metropolis',
  );

  static TextStyle hintStyle = TextStyle(
    fontSize: 11.sp,
    fontWeight: FontWeightHelper.regular,
    fontFamily: 'Metropolis',
    color: AppColors.grey,
  );

  static TextStyle formTextStyle = TextStyle(
    fontSize: 14.sp,
    fontWeight: FontWeightHelper.medium,
    fontFamily: 'Metropolis',
  );


}
