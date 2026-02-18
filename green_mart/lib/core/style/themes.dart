import 'package:flutter/material.dart';
import 'package:green_mart/core/style/colors.dart';
import 'package:green_mart/core/style/text_style.dart';

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: 'poppins',
        scaffoldBackgroundColor: AppColors.backgroundColor,
        buttonTheme: ButtonThemeData(buttonColor: AppColors.primaryColor),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.primaryColor,
            maximumSize: Size(double.infinity, 55),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            foregroundColor: AppColors.backgroundColor,
          ),
        ),

        inputDecorationTheme: InputDecorationTheme(
          hintStyle: TextStyles.caption2,
          fillColor: AppColors.accentColor,
          // prefixIcon: Icon(Icons.email),
          // suffixIcon: Icon(Icons.check),
          filled: true,

          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(20),
            borderSide: BorderSide.none,
          ),

          //  enabledBorder: OutlineInputBorder(
          //   borderRadius: BorderRadius.circular(20),
          //     borderSide: BorderSide(color: AppColors.grayColor)
          //     ),
          //     focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(20),
          //     borderSide: BorderSide(color: AppColors.grayColor)
          //     ),
          //     errorBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(20),
          //     borderSide: BorderSide(color: AppColors.grayColor)
          //     ),
          //     focusedErrorBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(20),
          //     borderSide: BorderSide(color: AppColors.grayColor)
          //     ),
        ),

        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.primaryColor,
          onSurface: AppColors.textColor,
        ),
      ),
      /*builder: (context, child) {
        return SafeArea(
          top: false,
          bottom: Platform.isAndroid,
          child: child ?? Container(),
        );
      },*/
    );
  }
}
