import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ConstantApp {
  static SharedPreferences? sharedPreferences;
  static String lang = "ar";
  static String countryCode = "Ar";

  static double getWidth(BuildContext context) {
    return MediaQuery.of(context).size.width;
  }

  static double getHeight(BuildContext context) {
    return MediaQuery.of(context).size.height;
  }

  static double getSize(BuildContext context) {
    return isWebMobile
        ? MediaQuery.of(context).size.height / MediaQuery.of(context).size.width
        : MediaQuery.of(context).size.width /
            MediaQuery.of(context).size.height;
  }

  static TextStyle textStyle({
    required BuildContext context,
    Color color = Colors.black87,
    double size = 0,
    FontWeight fontWeight = FontWeight.w600,
  }) {
    return TextStyle(
      color: color,
      fontSize: size == 0 ? isWebMobile?getSize(context) * 7:getSize(context) * 10 : size,
      fontWeight: fontWeight,
    );
  }

  static final isWebMobile = kIsWeb &&
      (defaultTargetPlatform == TargetPlatform.iOS ||
          defaultTargetPlatform == TargetPlatform.android);
}
