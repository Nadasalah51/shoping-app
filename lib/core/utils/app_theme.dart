import 'package:flutter/material.dart';

abstract class AppTheme {
  static ThemeData light = ThemeData(
    scaffoldBackgroundColor: Color(0xffEBEBEB),
    appBarTheme: AppBarTheme(
      backgroundColor: Color(0xffEBEBEB),
      centerTitle: true,
      iconTheme: IconThemeData(
        color: Color(0xff121212),
      )
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: Color(0xff121212),
        textStyle: TextStyle(
          color: Color(0xffFFFFFF),
          fontSize: 16,
          fontWeight: FontWeight.w500
        )
      )
    ),
  bottomNavigationBarTheme: BottomNavigationBarThemeData(
        selectedItemColor: const Color(0xff212121),
        unselectedItemColor: const Color(0xff5C5C5C),
        type: BottomNavigationBarType.fixed,
        showSelectedLabels: true,
        selectedLabelStyle: TextStyle(
          fontWeight: FontWeight.w500,
          fontSize: 16,
          color: Color(0xff212121),
        ),
        unselectedLabelStyle: TextStyle(
          fontWeight: FontWeight.w500,
          fontSize: 15,
          color: Color(0xff5C5C5C),
        ),),
        textTheme: TextTheme(
          displayLarge: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: Color(0xff1F1F1F)
          ),
          displayMedium: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w400,
            color: Color(0xff1F1F1F),
          ),
          displaySmall: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w500,
            color: Color(0xff1F1F1F),
          ),
        )
  );
  static ThemeData dark = ThemeData();
}
