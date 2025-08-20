import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppThemes{
  static const cBlue = Color(0xFF093FB4);
  static const lightGrey = Color(0xFFF2F2F2);
  static const darkGrey = Color(0xFF9AA6B2);
  static const black0F0E0E = Color(0xFF0F0E0E);
  static const whiteFFFCFB = Color(0xFFFFFCFB);

  static ThemeData defaultTheme(BuildContext context){

    var baseTheme = ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      primaryColor: whiteFFFCFB,
      appBarTheme: AppBarTheme(
        backgroundColor: whiteFFFCFB,
        foregroundColor: black0F0E0E,
        surfaceTintColor: whiteFFFCFB,
        iconTheme: IconThemeData(color: black0F0E0E),
        elevation: 0.0,
        centerTitle: true,
        toolbarHeight: 80
      ),
      scaffoldBackgroundColor: whiteFFFCFB,
      tabBarTheme: TabBarThemeData(
        labelColor: black0F0E0E
      )
    );

    return baseTheme.copyWith(
      textTheme: GoogleFonts.aBeeZeeTextTheme(baseTheme.textTheme)
    );
  }
}