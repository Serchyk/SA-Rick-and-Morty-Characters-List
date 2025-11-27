import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:rickandmortycharacterslistsa/core/core_utils.dart';

class AppTextTheme {
  static TextTheme get textTheme {
    return TextTheme(
      headlineSmall: TextStyle(
        fontSize: 24.tsp,
        fontWeight: FontWeight.w400,
        fontStyle: FontStyle.normal,
      ),
      titleLarge: TextStyle(
        fontSize: 20.tsp,
        fontWeight: FontWeight.w400,
        fontStyle: FontStyle.normal,
        height: 1.2,
      ),
      bodyLarge: TextStyle(
        fontSize: 16.tsp,
        fontWeight: FontWeight.w400,
        fontStyle: FontStyle.normal,
        height: 1.5,
      ),
      bodyMedium: TextStyle(
        fontSize: 14.tsp,
        fontWeight: FontWeight.w400,
        fontStyle: FontStyle.normal,
      ),
      bodySmall: TextStyle(
        fontSize: 12.tsp,
        fontWeight: FontWeight.w400,
        fontStyle: FontStyle.normal,
      ),
      labelSmall: TextStyle(
        fontSize: 10.tsp,
        fontWeight: FontWeight.w400,
        fontStyle: FontStyle.normal,
        height: 1.72,
      ),
    );
  }
}
