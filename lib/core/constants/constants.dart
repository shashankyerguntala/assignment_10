import 'dart:ui';

import 'package:flutter/material.dart';

class Constants {
  static Color highlightColor = Color(0xff7583CA);
  static Color textColor = Color(0xff3F414E);
  static Color boxColor = Color(0xffA1A4B2);
  static ButtonStyle elevatedButtonStyle = ElevatedButton.styleFrom(
    backgroundColor: Colors.grey,
    foregroundColor: textColor,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(12),
      side: BorderSide(color: Colors.grey, width: 1),
    ),
    elevation: 0,
    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
    textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
  );
}
