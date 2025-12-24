import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

var radius = BorderRadius.circular(25.r);
var horizontalPadding = 25.w;
var verticalPadding = 25.h;

/// Colors
Color primary = const Color(0xFF2CA294);
Color secondary = const Color(0xFF70E3D6);
Color lightSecondary = const Color(0xFFF3ACAB9);
// Color secondary = const Color(0xFFBB4D93);
Color textColor = const Color(0xFF003A33);
Color grey = const Color(0xff999999);
Color black = Color(0xFF333333);
Color greyLight = Color(0xffE7E7E7);
Color white = Colors.white;

LinearGradient gradientauth = LinearGradient(
  colors: [
    black.withOpacity(0.8),
    black.withOpacity(0.4),
  ],
  begin: Alignment.bottomCenter,
  end: Alignment.topCenter,
  stops: [0.4, 0.5],
);

/// For Material Colors
MaterialColor createMaterialColor(Color color) {
  List strengths = <double>[.05];
  final swatch = <int, Color>{};
  final int r = color.red, g = color.green, b = color.blue;

  for (int i = 1; i < 10; i++) {
    strengths.add(0.1 * i);
  }
  for (var strength in strengths) {
    final double ds = 0.5 - strength;
    swatch[(strength * 1000).round()] = Color.fromRGBO(
      r + ((ds < 0 ? r : (255 - r)) * ds).round(),
      g + ((ds < 0 ? g : (255 - g)) * ds).round(),
      b + ((ds < 0 ? b : (255 - b)) * ds).round(),
      1,
    );
  }
  return MaterialColor(color.value, swatch);
}
