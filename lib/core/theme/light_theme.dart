import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../utils/app_color.dart';

ThemeData lightTheme = ThemeData(
  primaryColor: AppColors.primaryColor,
  primarySwatch: Colors.purple,
  backgroundColor: AppColors.myWhite,
  scaffoldBackgroundColor: AppColors.myWhite,
  appBarTheme: AppBarTheme(
    centerTitle: true,
    elevation: 0,
    backgroundColor: AppColors.myWhite,
    titleTextStyle: TextStyle(
      fontSize: 20.sp,
      fontWeight: FontWeight.w500,
      color: AppColors.dark,
    ),

    iconTheme: IconThemeData(
      color: AppColors.dark,
      size: 20.r,
    ),
  ),
  textTheme: TextTheme(
    bodySmall: TextStyle(
      fontSize: 16,
      fontWeight: FontWeight.w500,
      color: AppColors.myWhite,

    ),
    bodyMedium: TextStyle(
      fontSize: 20,
      fontWeight: FontWeight.w500,
      color: AppColors.dark,
    ),
    bodyLarge:TextStyle(
      fontSize: 24,
      fontWeight: FontWeight.w600,
      color: AppColors.myWhite,
    ),
    displaySmall: TextStyle(
      fontSize: 14,
      fontWeight: FontWeight.w400,
      color: AppColors.myWhite,
    ),



  ),
  iconTheme: IconThemeData(
    color: AppColors.dark,
    size: 20.r,
  ),
  bottomNavigationBarTheme: BottomNavigationBarThemeData(
    // backgroundColor: AppColors.myWhite,
    //   elevation: 5,
    unselectedIconTheme: IconThemeData(
      size: 14.r,
    ),
    selectedIconTheme: IconThemeData(
      size: 14.r,
    ),
    //   unselectedIconTheme: IconThemeData(
    //     color: AppColors.colorIconButtonNavBar,
    //     size: 20,
    //   ),
    elevation: 8,
    selectedItemColor: AppColors.primaryColor,
    selectedLabelStyle: TextStyle(
      fontSize: 12.sp,
      fontWeight: FontWeight.w400,
      color: AppColors.primaryColor,

    ),
    unselectedLabelStyle: TextStyle(
      fontSize: 12.sp,
      fontWeight: FontWeight.w400,
      color: AppColors.myWhite,
    ),
    unselectedItemColor: AppColors.dark,

  ),

  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ButtonStyle(
      shape: MaterialStateProperty.resolveWith((_) {
        return RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(
            8.r,
          ),
        );
      }),
      animationDuration: const Duration(milliseconds: 2000),
      overlayColor: MaterialStateProperty.resolveWith(
              (states) => AppColors.primaryColor),

      foregroundColor: MaterialStateProperty.resolveWith((states) {
        return AppColors.myWhite;
      }),
      backgroundColor: MaterialStateProperty.resolveWith((states) {
        if (states.contains(MaterialState.pressed)) {
          return AppColors.primaryColor;
        }
        return AppColors.primaryColor;
      }),
    ),
  ),
);
