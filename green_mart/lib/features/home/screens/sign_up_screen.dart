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
              Text('Sign Up', style: TextStyles.title),
              const SizedBox(height: 16),
              Text(
                'Enter your Credentials to continue',
                style: TextStyles.caption2.copyWith(color: AppColors.grayColor),
              ),
              const SizedBox(height: 36),
              Text(
                'Username',
                style: TextStyles.body.copyWith(
                  color: AppColors.grayColor,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 7),
              CustomTextFormFeild(
                KeyboardType: TextInputType.emailAddress,
                hintText: 'Enter Your Username',
              ),
              const SizedBox(height: 16),
              Text(
                'Email',
                style: TextStyles.body.copyWith(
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

              const SizedBox(height: 16),
              Text.rich(
                TextSpan(
                  children: [
                    TextSpan(
                      text: 'By Continuing You agree to our',
                      style: TextStyles.caption2.copyWith(),
                    ),

                    WidgetSpan(
                      alignment: PlaceholderAlignment.middle,
                      child: TextButton(
                        onPressed: () {},
                        child: Text(
                          'Terms of Service',
                          style: TextStyles.caption1.copyWith(
                            color: AppColors.primaryColor,
                          ),
                        ),
                      ),
                    ),

                    TextSpan(
                      text: 'and',
                      style: TextStyles.caption2.copyWith(),
                    ),

                    WidgetSpan(
                      alignment: PlaceholderAlignment.middle,
                      child: TextButton(
                        onPressed: () {},
                        child: Text(
                          'privacy policy',
                          style: TextStyles.caption1.copyWith(
                            color: AppColors.primaryColor,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 16),
              MainButton(text: 'Sign Up', onPressed: () {}),
              const SizedBox(height: 16),
              Text.rich(
                TextSpan(
                  children: [
                    TextSpan(
                      text: 'Already have an account?',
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
