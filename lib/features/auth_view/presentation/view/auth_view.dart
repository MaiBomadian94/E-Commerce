import 'package:e_commerce_app/core/utils/app_regex.dart';
import 'package:e_commerce_app/core/utils/app_spacing.dart';
import 'package:e_commerce_app/core/utils/theming/app_text_style.dart';
import 'package:e_commerce_app/core/presentation/shared_widgets/custom_text_form_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/presentation/shared_widgets/custom_elevated_button.dart';
import '../../../../core/utils/auth_type_enum.dart';

class AuthView extends StatefulWidget {
  const AuthView({super.key});

  @override
  State<AuthView> createState() => _AuthViewState();
}

class _AuthViewState extends State<AuthView> {
  AuthTypeEnum _authEnumType = AuthTypeEnum.register;
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: AppSpacing.md,
            vertical: AppSpacing.xl,
          ),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  _authEnumType == AuthTypeEnum.register ? 'Sign up ' : 'Login',
                  style: AppTextStyle.headline,
                ),
                SizedBox(height: 72.h),
                CustomTextFormField(
                  hintText: 'Email',
                  controller: _emailController,
                  keyboardType: TextInputType.emailAddress,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Email is required';
                    } else if (!AppRegex.isEmailValid(value)) {
                      return 'Invalid email';
                    }
                    {
                      return null;
                    }
                  },
                ),
                SizedBox(height: AppSpacing.sm),
                CustomTextFormField(
                  hintText: 'Password',
                  obscureText: true,
                  controller: _passwordController,
                  keyboardType: TextInputType.visiblePassword,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Password is required';
                    } else if (!AppRegex.isPasswordValid(value)) {
                      return 'Invalid password';
                    }
                    return null;
                  },
                ),
                SizedBox(height: AppSpacing.md),
                InkWell(
                  onTap: () {},
                  child: Align(
                    alignment: Alignment.centerRight,
                    child: Text(
                      _authEnumType == AuthTypeEnum.login
                          ? 'Forgot your password?'
                          : '',
                      style: AppTextStyle.textTitle14medium,
                    ),
                  ),
                ),

                SizedBox(height: AppSpacing.md),

                CustomElevatedButton(
                  buttonTitle: _authEnumType == AuthTypeEnum.register
                      ? 'SIGN UP'
                      : 'LOGIN',
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      print('Loggedin');
                    }
                  },
                ),
                SizedBox(height: AppSpacing.md),

                InkWell(
                  onTap: () {
                    setState(() {
                      if (_authEnumType == AuthTypeEnum.register) {
                        _authEnumType = AuthTypeEnum.login;
                      } else {
                        _authEnumType = AuthTypeEnum.register;
                      }
                    });
                  },
                  child: Align(
                    alignment: Alignment.center,
                    child: Text(
                      _authEnumType == AuthTypeEnum.register
                          ? 'Already Have an account ? Login'
                          : 'Don\'t have an account ? Sign up',
                      style: AppTextStyle.textTitle14medium,
                    ),
                  ),
                ),
                Spacer(),
                Align(
                  alignment: Alignment.center,
                  child: Text(
                    _authEnumType == AuthTypeEnum.register
                        ? 'Or Sign up with'
                        : 'Or Login with',
                    style: AppTextStyle.textTitle14medium,
                  ),
                ),

                SizedBox(height: AppSpacing.md),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      height: 64.h,
                      width: 92.w,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(24.r),
                      ),
                      child: Icon(Icons.add),
                    ),
                    SizedBox(width: AppSpacing.md),

                    Container(
                      height: 64.h,
                      width: 92.w,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(24.r),
                      ),
                      child: Icon(Icons.add),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
