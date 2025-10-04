// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:second_project/Shared/Shared_themes/config.dart';

class Sharedcolors {
  static Color orangecolor = Color(0xfffb9856);
  static Color suborange = Color(0xff966683);
  static Color green = Color(0xff35b9ad);
  static Color blue = Color(0xff195c81);

  static ThemeData light(BuildContext context) {
    return ThemeData.light().copyWith(
      scaffoldBackgroundColor: Color(0xffedf7f4),
      appBarTheme: AppBarTheme(
          backgroundColor: Colors.transparent,
          titleTextStyle:
              TextStyle(color: Colors.black, fontSize: context.LargeFont),
          centerTitle: true,
          elevation: 0.0,
          iconTheme: IconThemeData(color: Colors.black),
          actionsIconTheme: IconThemeData(color: Colors.black)),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
          selectedIconTheme: IconThemeData(color: Colors.blue),
          selectedItemColor: Colors.blue,
          selectedLabelStyle: TextStyle(color: Colors.blue)),
      dividerColor: Colors.black,
    );
  }

  static ThemeData dark(BuildContext context) {
    return ThemeData.dark().copyWith(
      scaffoldBackgroundColor: Colors.black,
      appBarTheme: AppBarTheme(
          backgroundColor: Colors.transparent,
          titleTextStyle:
              TextStyle(color: Colors.white, fontSize: context.LargeFont),
          centerTitle: true,
          elevation: 0.0,
          iconTheme: IconThemeData(color: Colors.white),
          actionsIconTheme: IconThemeData(color: Colors.white)),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
          selectedIconTheme: IconThemeData(color: Colors.white),
          selectedItemColor: Colors.white,
          selectedLabelStyle: TextStyle(color: Colors.white)),
      dividerColor: Colors.white,
    );
  }
}
