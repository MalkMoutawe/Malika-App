
import 'package:flutter/material.dart';
import 'm_colors.dart';

class MText {
  final MColors colors = MColors();

  final String fontFamily = 'Inter';

  TextStyle get brandWordmark => TextStyle(
        fontSize: 32,
        fontWeight: FontWeight.normal,
        color: colors.inkCharcoal,
      );

  TextStyle get heading => TextStyle(
        fontFamily: fontFamily,
        fontSize: 32,
        height: 1.25,
        fontWeight: FontWeight.bold,
        color: colors.inkCharcoal,
      );

  TextStyle get subheading => TextStyle(
        fontFamily: fontFamily,
        fontSize: 20,
        height: 1.4,
        fontWeight: FontWeight.w600,
        color: colors.inkCharcoal,
      );

  TextStyle get body => TextStyle(
        fontFamily: fontFamily,
        fontSize: 15,
        height: 1.6,
        fontWeight: FontWeight.normal,
        color: colors.inkCharcoal,
      );

  TextStyle get button => TextStyle(
        fontFamily: fontFamily,
        fontSize: 14,
        fontWeight: FontWeight.w500,
        color: colors.cardSurface,
      );
}
