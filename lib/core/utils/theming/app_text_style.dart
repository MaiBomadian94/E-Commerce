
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
}
