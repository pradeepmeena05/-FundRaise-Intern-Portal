import 'package:flutter/material.dart';

class UiHelper {
  static Text customText({
    required String text,
    required double fontSize,
    required String fontFamily,
    FontWeight?fontWeight,
    Color? color,
  }) {
    return Text(
      text,
      style: TextStyle(
        fontSize: fontSize,
        fontFamily: fontFamily,
        color: color ?? Colors.black,
        fontWeight:fontWeight??FontWeight.bold
      ),
    );
  }
}
