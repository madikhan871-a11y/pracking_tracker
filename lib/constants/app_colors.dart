import 'package:flutter/material.dart';

class AppColors {
  static const Color background = Color(0xFFF4F7FB);
  static const Color surface = Colors.white;
  static const Color navy = Color(0xFF101828);
  static const Color navySoft = Color(0xFF1D2939);

  static const Color blue = Color(0xFF3867FF);
  static const Color cyan = Color(0xFF27C4F5);

  static const Color green = Color(0xFF18B878);
  static const Color red = Color(0xFFFF5B62);
  static const Color yellow = Color(0xFFF6B73C);

  static const Color text = Color(0xFF101828);
  static const Color muted = Color(0xFF667085);
  static const Color border = Color(0xFFE4E7EC);

  static const LinearGradient heroGradient = LinearGradient(
    colors: [
      Color(0xFF111C3A),
      Color(0xFF253B8F),
    ],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}