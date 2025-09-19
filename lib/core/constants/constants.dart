import 'package:flutter/material.dart';

class Constants {
  static Color highlightColor = const Color(0xff7583CA);
  static Color textColor = const Color(0xff3F414E);
  static Color boxColor = const Color(0xffA1A4B2);

  static ElevatedButtonThemeData elevatedButtonTheme = ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: const Color.fromARGB(118, 158, 158, 158),
      foregroundColor: textColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(
          color: const Color.fromARGB(121, 158, 158, 158),
          width: 1,
        ),
      ),
      elevation: 0,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
    ),
  );
}
