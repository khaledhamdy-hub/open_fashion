import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:open_fashion/components/custom_text.dart';


class Header extends StatelessWidget {
  const Header({super.key,required this.text,this.space=10});
  final String text;
  final double space ;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Gap(30),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CustomText(
              text: text.toUpperCase(),
              fontSize: 24,
              space: space,
              color: Color(0xFF000000),
            ),
          ],
        ),
        Gap(5),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset("assets/cover/12.png", color: Colors.black),
          ],
        ),
        Gap(30),
      ],
    );
  }
}
