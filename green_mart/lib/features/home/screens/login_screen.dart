import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:green_mart/components/app_images.dart';
import 'package:green_mart/core/style/Colors.dart';
import 'package:green_mart/core/style/text_style.dart';
import 'package:green_mart/core/widgets/custom_text_form_feild.dart';
import 'package:green_mart/core/widgets/main_button.dart';
import 'package:green_mart/core/widgets/password_text_form_feild.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SvgPicture.asset(AppImages.carrot1),
              const SizedBox(height: 16),
              Text('Login', style: TextStyles.title),
              const SizedBox(height: 16),
              Text(
                'Enter your Email and Password',
                style: TextStyles.caption2.copyWith(color: AppColors.grayColor),
              ),
              const SizedBox(height: 36),
              Text(
                'Email',
                style: TextStyles.caption2.copyWith(
                  color: AppColors.grayColor,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 7),
              CustomTextFormFeild(
                KeyboardType: TextInputType.emailAddress,
                hintText: 'xxxxx@gmail.com',
              ),
              const SizedBox(height: 16),
              Text(
                'Password',
                style: TextStyles.body.copyWith(
                  color: AppColors.grayColor,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 7),
              PasswordTextFormFeild(hintText: '********'),
              const SizedBox(height: 10),
              Align(
                alignment: AlignmentGeometry.centerRight,
                child: TextButton(
                  onPressed: () {},
                  style: TextButton.styleFrom(
                    padding: EdgeInsetsGeometry.zero,
                    minimumSize: Size.zero,
                  ),
                  child: Text(
                    'Forget Passward?',
                    style: TextStyles.caption1.copyWith(
                      color: AppColors.primaryColor,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              MainButton(text: 'Login', onPressed: () {}),
              const SizedBox(height: 16),
              Text.rich(
                TextSpan(
                  children: [
                    TextSpan(
                      text: 'Don\'t have an account?',
                      style: TextStyles.caption2.copyWith(),
                    ),
                    WidgetSpan(
                      alignment: PlaceholderAlignment.middle,
                      child: TextButton(
                        onPressed: () {},
                        child: Text(
                          'Sign Up',
                          style: TextStyles.caption1.copyWith(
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
        ),
      ),
    );
  }
}
