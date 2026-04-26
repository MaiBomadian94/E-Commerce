import 'package:e_commerce_app/core/utils/theming/app_text_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../utils/theming/app_colors.dart';

class CustomTextFormField extends StatelessWidget {
  const CustomTextFormField({
    super.key,
    this.controller,
    this.validator,
    required this.hintText,
    this.obscureText = false, this.keyboardType,
  });

  final TextEditingController? controller;
  final bool obscureText;

  final String hintText;
  final String? Function(String?)? validator;
  final TextInputType? keyboardType;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(4.r),
      ),
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 14.h),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(hintText, style: AppTextStyle.hintStyle),
                TextFormField(
                  validator: validator,
                  keyboardType: keyboardType,
                  cursorColor: AppColors.black,
                  cursorWidth: 1.0,
                  cursorHeight: 12,
                  obscureText: obscureText,
                  controller: controller,
                  style: AppTextStyle.formTextStyle,
                  decoration: InputDecoration(

                    isDense: true,
                    contentPadding: EdgeInsets.zero,
                    border: InputBorder.none,
                    focusedBorder: const OutlineInputBorder(
                      borderSide: BorderSide.none,
                    ),
                    enabledBorder: const OutlineInputBorder(
                      borderSide: BorderSide.none,
                    ),
                    errorBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(4.r),
                      borderSide: const BorderSide(
                        color: AppColors.primaryColor,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );

    //   TextFormField(
    //   style: AppTextStyle.formTextStyle,
    //   controller: controller,
    //   cursorColor: AppColors.black,
    //   cursorWidth: .8,
    //   cursorHeight: 12,
    //   decoration: InputDecoration(
    //
    //     label: Align(
    //       alignment: Alignment.centerLeft,
    //       child: Text(
    //         'Name',
    //         style: TextStyle(
    //           fontSize: 13,
    //           color: Colors.grey.shade500,
    //         ),
    //       ),
    //     ),
    //     floatingLabelBehavior: FloatingLabelBehavior.never,
    //     hintText: hintText,
    //     filled: true,
    //     fillColor: AppColors.white,
    //     hintStyle: AppTextStyle.hintStyle,
    //     border: OutlineInputBorder(
    //       borderRadius: BorderRadius.circular(4.r),
    //       borderSide: BorderSide.none,
    //     ),
    //     enabledBorder: OutlineInputBorder(
    //       borderRadius: BorderRadius.circular(4.r),
    //       borderSide: BorderSide.none,
    //     ),
    //     focusedBorder: OutlineInputBorder(
    //       borderRadius: BorderRadius.circular(4.r),
    //       borderSide: BorderSide.none,
    //     ),
    //     errorBorder: OutlineInputBorder(

    //     ),
    //     contentPadding: const EdgeInsets.symmetric(
    //       horizontal: 16,
    //       vertical: 14,
    //     ),
    //   ),
    //   validator: validator,
    //
    //
    // );
  }
}
