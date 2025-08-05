import 'dart:io';

import 'package:flutter/material.dart';

class Styles {
  static ButtonStyle iOSButtonStyle = ElevatedButton.styleFrom(
      backgroundColor: Colors.black,
      foregroundColor: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
      ),
      padding: const EdgeInsets.fromLTRB(0, 14, 0, 14),
      minimumSize: Size(double.infinity, Platform.isIOS ? 50 : 40),
      elevation: 0);

  static ButtonStyle iOSBorderedButtonStyle = ElevatedButton.styleFrom(
      backgroundColor: Colors.white,
      foregroundColor: Colors.black,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
      ),
      padding: const EdgeInsets.fromLTRB(0, 20, 0, 20),
      minimumSize: const Size(double.infinity, 50),
      elevation: 0,
      side: const BorderSide(width: 1, color: Colors.black));

  static InputDecoration inputBasicsIos = InputDecoration(
      filled: true,
      fillColor: Colors.white,
      enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.0),
          borderSide: const BorderSide(
            color: Color(0xffE5E5E5), // Gray border
            width: 1,
          )),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12.0),
        borderSide: const BorderSide(
          color: Color(0xffE5E5E5),
          width: 2,
        ),
      ),
      contentPadding: EdgeInsets.symmetric(vertical: 10, horizontal: 10),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12.0),
        borderSide: const BorderSide(
          color: Colors.redAccent,
          width: 2,
        ),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12.0),
        borderSide: const BorderSide(
          color: Colors.redAccent,
          width: 2,
        ),
      ),
      disabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.0),
          borderSide: const BorderSide(
            color: Color(0xffE5E5E5),
            width: 1,
          )));

  static InputDecoration inputBasicsAndroid = InputDecoration(
      filled: true,
      fillColor: Colors.white,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12.0),
        borderSide: const BorderSide(color: Colors.black, width: 2),
      ),
      enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.0),
          borderSide: const BorderSide(
            color: Colors.black, // Gray border
            width: 2,
          )),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12.0),
        borderSide: const BorderSide(
          color: Colors.black,
          width: 2,
        ),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12.0),
        borderSide: const BorderSide(
          color: Colors.redAccent,
          width: 2,
        ),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12.0),
        borderSide: const BorderSide(
          color: Colors.redAccent,
          width: 2,
        ),
      ),
      disabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.0),
          borderSide: const BorderSide(
            color: Colors.black,
            width: 2,
          )));

  static Color entryColor = const Color(0xff86BE54);
  static Color intermediateColor = const Color(0xffFDE227);
  static Color advancedColor = const Color(0xffF5A470);

  static TextStyle androidButtonTextStyle = const TextStyle(
    fontFamily: 'ArialBold',
    letterSpacing: 2,
  );

  static TextStyle policyTitleStyle = const TextStyle(
      fontSize: 16, fontWeight: FontWeight.bold, fontFamily: "Poppins");

  static TextStyle policyParagraphStyle = const TextStyle(
      fontSize: 14, fontWeight: FontWeight.w400, fontFamily: "Poppins");

  Color hexToColor(String? hex) {
    if (hex == null || hex.isEmpty) {
      return Colors.transparent;
    }
    try {
      hex = hex.replaceAll("#", "");
      if (hex.length == 6) {
        hex = "FF$hex";
      }
      return Color(int.parse(hex, radix: 16));
    } catch (e) {
      return Colors.transparent;
    }
  }
}
