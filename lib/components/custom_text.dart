import 'dart:ffi';

import 'package:flutter/material.dart';

class CustomText extends StatelessWidget {
  const CustomText({
    super.key,
    required this.text,
    required this.fontSize,
    required this.color,
    this.space = 0,
    this.weight = FontWeight.w400,
  });

  final String text;

  final double fontSize;

  final Color color;

  final double space;

  final FontWeight weight ;


  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(fontSize: fontSize,
          color: color,
          letterSpacing: space,
          fontFamily: "TenorSans",
          fontWeight:weight,decoration: TextDecoration.none),
      textScaleFactor: 1.0,
    );
  }
}
