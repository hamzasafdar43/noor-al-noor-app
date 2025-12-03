import 'package:flutter/material.dart';

class AppColors {
  static const Color primaryTextColor = Color(0xFF4C4F4D);
  static const Color locationIconColor = Color(0xFF4C4F4D);
  static const Color searchIconColor = Color(0xFF181B19);

  static const Color secondaryColor = Color(0xFFF2F3F2);

  static const Color secondaryTextColor = Color(0xFF7C7C7C);
  static const Color secondaryTextColor2 = Color(0xFF181725);
  static const Color secondaryTextColor3 = Color(0xFF53B175);
  static const Color blackColor = Colors.black;
  static const Color cardItemAddButtonColor = Color(0xFF53B175);
}

class AppShadows {
  // Your custom shadow
  static const List<BoxShadow> bottomNavShadow = [
    BoxShadow(
      color: Color.fromRGBO(85, 94, 88, 0.09), // rgba(85, 94, 88, 0.09)
      blurRadius: 20,
      spreadRadius: 5,
      offset: Offset(0, -4), // shadow moves upward
    ),
  ];

  // If you want more shadows, you can add like this:
  static const List<BoxShadow> cardShadow = [
    BoxShadow(
      color: Color.fromRGBO(0, 0, 0, 0.05),
      blurRadius: 10,
      spreadRadius: 2,
      offset: Offset(0, 4),
    ),
  ];

  static List<BoxShadow>? get bottomNavbarShadow => null;
}
