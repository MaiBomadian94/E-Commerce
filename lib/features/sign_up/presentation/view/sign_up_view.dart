import 'package:e_commerce_app/core/utils/app_spacing.dart';
import 'package:e_commerce_app/core/utils/theming/app_text_style.dart';
import 'package:e_commerce_app/core/presentation/shared_widgets/custom_text_form_field.dart';
import 'package:flutter/material.dart';

import '../../../../core/presentation/shared_widgets/custom_elevated_button.dart';

class SignUpView extends StatelessWidget {
  const SignUpView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: AppSpacing.md,
          vertical: AppSpacing.xl,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Text('Sign up ', style: AppTextStyle.headline),
            CustomTextFormField(hintText: 'Email'),
            SizedBox(height: AppSpacing.sm),
            CustomTextFormField(hintText: 'Password', obscureText: true),
            SizedBox(height: AppSpacing.md),
            Align(
              alignment: Alignment.centerRight,
              child: Text(
                'Forgot your password?',
                style: AppTextStyle.textTitle14medium,
              ),
            ),

            SizedBox(height: AppSpacing.md),

              CustomElevatedButton(buttonTitle: 'LOGIN')

          ],
        ),
      ),
    );
  }
}
