import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class MyTheme {
  ThemeData get themeData {
    return ThemeData.light().copyWith(
      dialogTheme: const DialogThemeData(
        backgroundColor: Color(0xFFFFFFFF),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(12)),
        ),
      ),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: Color(0xff0056D2),
        foregroundColor: Color.fromRGBO(255, 255, 255, 1),
      ),
      textTheme: GoogleFonts.manropeTextTheme(),
      scaffoldBackgroundColor: const Color(0xFFF9F9FF),
    );
  }
}
